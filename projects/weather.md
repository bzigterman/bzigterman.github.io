---
layout: page
title: Weather
permalink: /projects/weather/
imageurl: https://bzigterman.com/plots/temp_history.png
webappicon: /weather.png
---

## Champaign–Urbana Forecast

<p class="updated_time"> Latest data: 12:58 PM CT, December 24</p>

<picture>
  <source srcset="{{ site.baseurl }}/plots/weather_2026-12-24_1858.png"
          media="(min-width: 750px)">
  <img src="{{ site.baseurl }}/plots/weather_2026-12-24_1858_mobile.png" alt="" />
</picture>

Today's high is 28°, which is 30° *colder* than yesterday. Tomorrow is expected to be 10° **warmer** than today.

Currently:

- 26°
- Light Snow and Breezy
- 66% humidity
- 16 mph wind
- 100% cloud cover
- 29 AQI 🟩
- 0.54 inches of rain and 0.03 inches of snow in the past 24 hours

<h3>Outlook</h3>
<pre><code style="font-family: monospace; font-size: 0.75em;">Thu:  0.00"     24 --- 28
Fri:  0.00"    22 ------------ 38
<b>Sat:  0.01"            33 -------- 44</b>
<b>Sun:  0.00"          30 --------- 42</b>
Mon:  0.00"           32 ------- 41
Tue:  0.00"          31 ------- 40
Wed:  0.00"        28 ------- 37
Thu:  0.00"        28 --------- 40
Fri:  0.00"         29 ----------- 44
<b>Sat:  0.00"              36 ----------- 51</b>
<b>Sun:  0.32"                      47 --- 51</b>
Mon:  0.19"               37 -------- 48
Tue:  0.02"             34 -------- 45
Wed:  1.56"                   42 ------ 50
Thu:  0.11"             35 --------- 47
Fri:  0.00"          31 ------ 38</code></pre>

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


