# Stock reference images

`dtbo.img` is the original 8,388,608-byte KJ7 DTBO partition image, including
its OEM AVB footer. Its SHA-256 is:

```text
d460de2cd7035c9890563c91faa7e18676828e4885374e99e5e13de11f69530c
```

The Android build uses `../dtbo.img`, which is the separate build payload
without that OEM footer. Keep the stock image as an unchanged reference.
