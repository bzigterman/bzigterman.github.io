---
layout: page
title: Weather
permalink: /projects/weather/
imageurl: https://bzigterman.com/plots/temp_history.png
webappicon: /weather.png
---

## Champaign–Urbana Forecast

<p class="updated_time"> Latest data: 02:32 AM CT, December 10</p>

<picture>
  <source srcset="{{ site.baseurl }}/plots/weather_2026-12-10_0832.png"
          media="(min-width: 750px)">
  <img src="{{ site.baseurl }}/plots/weather_2026-12-10_0832_mobile.png" alt="" />
</picture>

Today's high is 46°, which is 3° *colder* than yesterday. Tomorrow is expected to be 0° *colder* than today.

Currently:

- 33°
- Clear
- 83% humidity
- 6 mph wind
- 0% cloud cover
- 40 AQI 🟩
- 0.04 inches of rain expected in the next 48 hours

<h3>Outlook</h3>
<pre><code style="font-family: monospace; font-size: 0.75em;">Thu:  0.03"              31 -------- 46
Fri:  0.00"              31 ------- 45
<b>Sat:  0.19"                  38 -------- 54</b>
<b>Sun:  0.20"               32 ------- 47</b>
Mon:  1.03"          22 ----- 32
Tue:  0.00"     12 -------- 28
Wed:  0.00"    9 ------------- 34
Thu:  0.00"         20 ------ 33
Fri:  0.48"         20 ------- 34
<b>Sat:  0.09"         20 ------ 32</b>
<b>Sun:  0.00"          22 ----- 33</b>
Mon:  0.00"         21 ----- 31
Tue:  0.00"        19 ------- 32
Wed:  0.00"             28 --- 34
Thu:  0.25"               33 -- 36</code></pre>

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


