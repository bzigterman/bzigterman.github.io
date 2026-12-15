---
layout: page
title: Weather
permalink: /projects/weather/
imageurl: https://bzigterman.com/plots/temp_history.png
webappicon: /weather.png
---

## Champaign–Urbana Forecast

<p class="updated_time"> Latest data: 05:33 AM CT, December 15</p>

<picture>
  <source srcset="{{ site.baseurl }}/plots/weather_2026-12-15_1134.png"
          media="(min-width: 750px)">
  <img src="{{ site.baseurl }}/plots/weather_2026-12-15_1134_mobile.png" alt="" />
</picture>

Today's high is 32°, which is 6° *colder* than yesterday. Tomorrow is expected to be 0° **warmer** than today.

Currently:

- 26°
- Misty
- 87% humidity
- 3 mph wind
- 16% cloud cover
- 25 AQI 🟩
- About 3.1 inches of snow on the ground
- 2.51 inches of snow in the past 24 hours
- 0.04 inches of snow and 0.01 inches of rain expected in the next 48 hours

<h3>Outlook</h3>
<pre><code style="font-family: monospace; font-size: 0.75em;">Tue:  0.00"       23 ----- 32
Wed:  0.00"   17 --------- 32
Thu:  0.04"       23 ------ 34
Fri:  0.00"     21 ------- 33
<b>Sat:  0.00"      22 ------- 34</b>
<b>Sun:  0.00"           30 ------- 43</b>
Mon:  0.00"              35 -------- 50
Tue:  0.00"                    46 ------ 56
Wed:  1.31"            32 -------------- 56
Thu:  0.00"      22 ------ 32
Fri:  0.00"    19 ----- 27
<b>Sat:  0.00"      22 ---------- 39</b>
<b>Sun:  0.02"            32 -------- 46</b>
Mon:  0.00"     20 -------------- 44
Tue:  0.00"     20 ----- 28
Wed:  0.00"       24 ------------ 44</code></pre>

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


