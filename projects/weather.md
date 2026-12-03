---
layout: page
title: Weather
permalink: /projects/weather/
imageurl: https://bzigterman.com/plots/temp_history.png
webappicon: /weather.png
---

## Champaign–Urbana Forecast

<p class="updated_time"> Latest data: 05:40 AM CT, December 03</p>

<picture>
  <source srcset="{{ site.baseurl }}/plots/weather_2026-12-03_1140.png"
          media="(min-width: 750px)">
  <img src="{{ site.baseurl }}/plots/weather_2026-12-03_1140_mobile.png" alt="" />
</picture>

Today's high is 58°, which is 1° **warmer** than yesterday. Tomorrow is expected to be 1° **warmer** than today.

Currently:

- 46°
- Clear
- 92% humidity
- 9 mph wind
- 4% cloud cover
- 42 AQI 🟩
- 0.5 inches of rain expected in the next 48 hours

<h3>Outlook</h3>
<pre><code style="font-family: monospace; font-size: 0.75em;">Thu:  0.00"              46 -------- 58
Fri:  0.50"                49 ------- 59
<b>Sat:  0.00"                 50 ----- 58</b>
<b>Sun:  1.64"               47 ----------- 63</b>
Mon:  0.02"      34 ---------- 48
Tue:  0.00"    31 ---------- 46
Wed:  0.00"     33 --------- 46
Thu:  0.00"      34 ---------- 48
Fri:  0.00"       35 ----------- 51
<b>Sat:  0.00"            43 --------- 56</b>
<b>Sun:  0.00"             44 ------- 54</b>
Mon:  0.20"                 50 ----- 58
Tue:  0.20"    31 ------------------- 59
Wed:  0.00"   30 -------- 42
Thu:  0.00"      34 -------- 46
Fri:  1.18"          40 -------- 51</code></pre>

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




