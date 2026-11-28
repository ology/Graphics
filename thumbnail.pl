#!/usr/bin/env perl
use v5.40;
use Imager ();

my $img = Imager->new(file => 'input.jpg')
    or die "Can't load image: ", Imager->errstr;

my $scaled = $img->scale(xpixels => 100)
    or die "Cannot scale image: ", $img->errstr;

$scaled->write(file => 'output.jpg')
    or die "Cannot save image: ", $scaled->errstr;