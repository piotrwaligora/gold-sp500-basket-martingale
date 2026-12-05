# Study 4 data check

Returns use consecutive common observations. Gaps are absolute differences in percentage points. Annualised price returns use actual elapsed days and 365.25 days per year.

| Series (left vs right) | Common range | Returns | Correlation | Mean gap (pp) | Left annual (%) | Right annual (%) | Largest gap (pp) | Ending date | Check |
|---|---|---:|---:|---:|---:|---:|---:|---|---|
| London vs D:\fx gold | 2013-10-16 to 2017-05-26 | 912 | 0.68084 | 0.5454 | -0.184 | -0.317 | 4.3058 | 2014-12-01 | FLAG |
| fja vs D:\fx S&P | 2013-10-16 to 2019-12-23 | 1557 | 0.85224 | 0.2579 | 10.677 | 10.724 | 5.3939 | 2016-06-23 | FLAG |
| Frankfurt USD vs London | 1979-01-02 to 1998-12-30 | 4938 | 0.80460 | 0.5443 | 1.181 | 1.199 | 11.0509 | 1980-01-23 | FLAG |

A FLAG indicates correlation below 0.95 and requires review before interpretation.

| Segment | First | Last | Days | Calendar gaps over 7 days within segment |
|---|---|---|---:|---|
| A | 1971-08-23 | 2011-09-16 | 10113 | None |
| B | 2013-10-16 | 2026-10-09 | 3388 | None |

## Gold in segment A

Frankfurt USD/oz levels before 1979 are multiplied by London / Frankfurt USD on 1979-01-02 (0.995205421). The switch earns the Frankfurt return from 1978-12-29 to 1979-01-02 and London returns thereafter. A missing fixing repeats the previous S&P trading day's panel price.

Intervals over seven calendar days between fresh gold observations on the segment A calendar: 1973-03-01 to 1973-03-19 (18 days).

Total carried gold days: 215.

| Year | Carried days |
|---|---:|
| 1971 | 2 |
| 1972 | 10 |
| 1973 | 21 |
| 1974 | 10 |
| 1975 | 9 |
| 1976 | 5 |
| 1977 | 5 |
| 1978 | 7 |
| 1979 | 4 |
| 1980 | 4 |
| 1981 | 5 |
| 1982 | 5 |
| 1983 | 5 |
| 1984 | 4 |
| 1985 | 4 |
| 1986 | 4 |
| 1987 | 4 |
| 1988 | 4 |
| 1989 | 4 |
| 1990 | 4 |
| 1991 | 4 |
| 1992 | 4 |
| 1993 | 5 |
| 1994 | 5 |
| 1995 | 4 |
| 1996 | 4 |
| 1997 | 4 |
| 1998 | 4 |
| 1999 | 6 |
| 2000 | 5 |
| 2001 | 4 |
| 2002 | 6 |
| 2003 | 4 |
| 2004 | 5 |
| 2005 | 5 |
| 2006 | 4 |
| 2007 | 4 |
| 2008 | 4 |
| 2009 | 4 |
| 2010 | 5 |
| 2011 | 5 |
