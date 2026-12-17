---
layout: page
title: Weather
permalink: /projects/weather/
imageurl: https://bzigterman.com/plots/temp_history.png
webappicon: /weather.png
---

## Champaign–Urbana Forecast

<p class="updated_time"> Latest data: 11:09% AM CT, December 17</p>

<picture>
  <source srcset="{{ site.baseurl }}/plots/weather_2026-12-17_1709.png"
          media="(min-width: 750px)">
  <img src="{{ site.baseurl }}/plots/weather_2026-12-17_1709_mobile.png" alt="" />
</picture>

Today's high is 36°, which is 4° **warmer** than yesterday. Tomorrow is expected to be 0° *colder* than today.

Currently:

- 34°
- Overcast
- 100% humidity
- 9 mph wind
- 100% cloud cover
- 50 AQI 🟩
- About 0.8 inches of snow on the ground
- 0.07 inches of rain and 0.03 inches of snow in the past 24 hours
- 0.02 inches of snow expected in the next 48 hours

<h3>Outlook</h3>
<pre><code style="font-family: monospace; font-size: 0.75em;">Thu:  0.08"          32 --- 36
Fri:  0.00"          31 -- 35
<b>Sat:  0.00"      26 -------- 39</b>
<b>Sun:  0.00"           33 ---------- 49</b>
Mon:  0.00"              38 ---------- 55
Tue:  0.00"                    48 --- 53
Wed:  0.85"                42 ---------- 57
Thu:  0.01"    22 ------------- 43
Fri:  0.00"   21 ----- 29
<b>Sat:  0.00"        29 --------- 43</b>
<b>Sun:  0.00"           33 ------- 44</b>
Mon:  0.00"             36 ------------ 56
Tue:  0.00"                  44 -------- 57
Wed:  0.00"              38 ------ 47
Thu:  0.32"             36 -------- 50
Fri:  1.18"                  44 ----- 53</code></pre>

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


