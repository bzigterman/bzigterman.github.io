---
layout: page
title: Weather
permalink: /projects/weather/
imageurl: https://bzigterman.com/plots/temp_history.png
webappicon: /weather.png
---

## Champaign–Urbana Forecast

<p class="updated_time"> Latest data: 02:32 PM CT, December 31</p>

<picture>
  <source srcset="{{ site.baseurl }}/plots/weather_2026-12-31_2032.png"
          media="(min-width: 750px)">
  <img src="{{ site.baseurl }}/plots/weather_2026-12-31_2032_mobile.png" alt="" />
</picture>

Today's high is 41°, which is 1° *colder* than yesterday. Tomorrow is expected to be 2° **warmer** than today.

Currently:

- 41°
- Mostly Clear
- 59% humidity
- 11 mph wind
- 24% cloud cover
- 70 AQI 🟨

<h3>Outlook</h3>
<pre><code style="font-family: monospace; font-size: 0.75em;">Thu:  0.00"        26 -------- 40
Fri:  0.00"             34 ----- 44
<b>Sat:  0.00"            32 ------ 45</b>
<b>Sun:  0.00"             34 ------ 46</b>
Mon:  0.31"                  44 -- 48
Tue:  0.00"                  44 --- 50
Wed:  0.00"                   46 --- 51
Thu:  0.00"                   46 ------ 58
Fri:  0.00"                    48 ------ 59
<b>Sat:  0.01"                41 ----- 50</b>
<b>Sun:  0.01"              36 -- 41</b>
Mon:  0.72"            32 -- 36
Tue:  0.18"         28 --- 32
Wed:  0.09"        25 ---- 33
Thu:  0.00"   16 -------- 30
Fri:  0.00"   16 -------- 31</code></pre>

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




