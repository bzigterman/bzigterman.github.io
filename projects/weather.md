---
layout: page
title: Weather
permalink: /projects/weather/
imageurl: https://bzigterman.com/plots/temp_history.png
webappicon: /weather.png
---

## Champaign–Urbana Forecast

<p class="updated_time"> Latest data: 08:34 PM CT, December 08</p>

<picture>
  <source srcset="{{ site.baseurl }}/plots/weather_2026-12-09_0234.png"
          media="(min-width: 750px)">
  <img src="{{ site.baseurl }}/plots/weather_2026-12-09_0234_mobile.png" alt="" />
</picture>

Today's high is 48°, which is 6° **warmer** than yesterday. Tomorrow is expected to be 1° *colder* than today.

Currently:

- 34°
- Clear
- 80% humidity
- 5 mph wind
- 0% cloud cover
- 22 AQI 🟩
- 0.06 inches of rain and 0.02 inches of snow expected in the next 48 hours

<h3>Outlook</h3>
<pre><code style="font-family: monospace; font-size: 0.75em;">Tue:  0.00"         31 ------------ 48
Wed:  0.00"         31 ------------ 48
Thu:  0.06"         32 ------ 40
Fri:  0.00"       29 ----------- 44
<b>Sat:  0.00"            36 -------------- 54</b>
<b>Sun:  0.93"                 43 ----- 49</b>
Mon:  1.08"         32 ---------- 45
Tue:  0.00"       29 ------ 37
Wed:  0.00"    25 ---- 30
Thu:  0.01"   24 -------- 34
Fri:  0.02"     26 ------- 36
<b>Sat:  0.00"     26 ------ 34</b>
<b>Sun:  0.00"      28 -------- 39</b>
Mon:  0.00"         31 -------- 42
Tue:  0.05"         32 ----------- 47
Wed:  0.37"    25 ----------------- 48</code></pre>

The current weather is posted regularly on Mastodon <a rel="me" href="https://mastodon.social/@ChampaignWeather">@ChampaignWeather@mastodon.social</a>

## [Compare Forecast Models »]({{ site.baseurl }}/projects/weather/forecasts)



## Temperature History

<iframe src="/interactive/champaign_weather_year.html" width="100%" height="500"> 
</iframe>

The chart above is my attempt at recreating the classic [*New York Times* weather chart](https://www.nytimes.com/interactive/2016/02/18/upshot/the-times-classic-weather-chart-now-online-with-3000-cities.html), which was [highlighted by Ed Tufte](https://www.edwardtufte.com/bboard/q-and-a-fetch-msg?msg_id=00014g) in his book *The Visual Display of Quantitative Information*.

## [Seasonal Forecast »]({{ site.baseurl }}/projects/weather/seasonal)

<picture>
  <source srcset="{{ site.baseurl }}/plots/temp_history.png"
          media="(min-width: 750px)">
  <img src="{{ site.baseurl }}/plots/temp_history_mobile.png" alt="" />
</picture>

## [Soil »]({{ site.baseurl }}/projects/weather/soil)

## Severe Thunderstorm Outlook

![](https://www.spc.noaa.gov/products/activity_loop.gif)

<p class="updated_time">Source: <a href="https://www.spc.noaa.gov">NOAA/NWS Storm Prediction Center</a>.</p> 


## Winter Storm Severity Index

![](https://www.wpc.ncep.noaa.gov/wwd/wssi/images/WSSI_Overall_CONUS.png)

<p class="updated_time">Source: <a href="https://www.wpc.ncep.noaa.gov/wwd/wssi/wssi.php">NOAA/NWS Weather Prediction Center</a>.</p> 


