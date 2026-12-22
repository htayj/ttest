# Loaded only in a private rxvt-unicode instance measuring stored styles.
# Read the entire visible grid in one callback, including unwritten cells.
# ROW_t and ROW_r without a second argument are the stock read-only API.
use strict;
use warnings;
use Fcntl qw(O_CREAT O_EXCL O_WRONLY);

sub copy_rows {
    my ($term, $nonce) = @_;
    return unless $term->nrow == 24 && $term->ncol == 80 && $term->view_start == 0;
    my ($text, $styles) = ("$nonce\n", "");
    for my $row (0 .. 23) {
        my $chars = $term->ROW_t($row);
        my $rend = $term->ROW_r($row);
        return unless defined $chars && $chars =~ /\A[ -~]{80}\z/
            && $rend && @$rend == 80;
        $text .= "$chars\n";
        $styles .= join("", map { sprintf "%08x", $_ } @$rend) . "\n";
    }
    return $text . $styles;
}

sub on_start {
    my ($term) = @_;
    my $dir = $ENV{XDG_RUNTIME_DIR};
    return unless defined $dir && $dir =~ m{\A/} && -d $dir && -o $dir
        && ((stat $dir)[2] & 0777) == 0700;
    my $request = "$dir/text.request";
    my $part = "$dir/text.screen.part";
    my $ready = "$dir/text.screen";
    $term->{reader} = urxvt::timer->new->interval(0.01)->cb(sub {
        return unless -f $request;
        open my $in, "<:raw", $request or return;
        my $line = <$in>;
        return unless defined $line && eof $in && $line =~ /\A([0-9a-f]{16}) sgr\n\z/;
        my $nonce = $1;
        close $in or return;
        my $body = copy_rows($term, $nonce) // "unreadable\n";
        sysopen my $out, $part, O_CREAT | O_EXCL | O_WRONLY, 0600 or return;
        print $out $body or return;
        close $out or return;
        unlink $request or return;
        rename $part, $ready unless -e $ready;
    });
    return;
}

sub on_destroy {
    my ($term) = @_;
    delete $term->{reader};
    return;
}
