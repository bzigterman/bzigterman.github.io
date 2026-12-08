---
layout: page
title: Weather
permalink: /projects/weather/
imageurl: https://bzigterman.com/plots/temp_history.png
webappicon: /weather.png
---

## Champaign–Urbana Forecast

<p class="updated_time"> Latest data: 02:40 AM CT, December 08</p>

<picture>
  <source srcset="{{ site.baseurl }}/plots/weather_2026-12-08_0840.png"
          media="(min-width: 750px)">
  <img src="{{ site.baseurl }}/plots/weather_2026-12-08_0840_mobile.png" alt="" />
</picture>

Today's high is 46°, which is 3° **warmer** than yesterday. Tomorrow is expected to be 2° *colder* than today.

Currently:

- 32°
- Clear
- 83% humidity
- 4 mph wind
- 0% cloud cover
- 20 AQI 🟩

<h3>Outlook</h3>
<pre><code style="font-family: monospace; font-size: 0.75em;">Tue:  0.00"      32 ------------ 46
Wed:  0.00"      32 ---------- 44
Thu:  0.17"         35 ---- 40
Fri:  0.00"    29 ------------ 44
<b>Sat:  0.02"          37 --------------- 55</b>
<b>Sun:  0.07"            39 -------- 48</b>
Mon:  0.07"         35 ------ 43
Tue:  0.00"    30 --------- 40
Wed:  0.10"    29 ---------- 42
Thu:  0.03"        34 -- 36
Fri:  0.12"    30 ------- 38
<b>Sat:  0.09"    29 -------- 39</b>
<b>Sun:  0.23"       33 --------- 44</b>
Mon:  0.00"    30 --------- 40
Tue:  0.00"     31 --------------- 49</code></pre>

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


