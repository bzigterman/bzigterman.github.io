---
layout: page
title: Weather
permalink: /projects/weather/
imageurl: https://bzigterman.com/plots/temp_history.png
webappicon: /weather.png
---

## Champaign–Urbana Forecast

<p class="updated_time"> Latest data: 02:08 AM CT, November 30</p>

<picture>
  <source srcset="{{ site.baseurl }}/plots/weather_2026-11-30_0808.png"
          media="(min-width: 750px)">
  <img src="{{ site.baseurl }}/plots/weather_2026-11-30_0808_mobile.png" alt="" />
</picture>

Today's high is 39°, which is 5° *colder* than yesterday. Tomorrow is expected to be 3° **warmer** than today.

Currently:

- 34°
- Overcast
- 88% humidity
- 13 mph wind
- 96% cloud cover
- 25 AQI 🟩
- 0.48 inches of rain in the past 24 hours

<h3>Outlook</h3>
<pre><code style="font-family: monospace; font-size: 0.75em;">Mon:  0.00"    32 ------ 39
Tue:  0.00"     33 ------ 41
Wed:  0.00"          39 ------------ 56
Thu:  0.00"                 49 -------- 60
Fri:  0.30"                  50 ----- 57
<b>Sat:  0.00"          40 -------- 50</b>
<b>Sun:  0.25"          40 ------- 49</b>
Mon:  0.00"       35 -------- 46
Tue:  0.02"    32 ------- 41
Wed:  0.00"    31 --------- 43
Thu:  0.00"     33 ----- 40
Fri:  0.21"     33 ---------- 46
<b>Sat:  0.03"      34 ------- 44</b>
<b>Sun:  0.00"    32 ------------ 47</b>
Mon:  0.12"            42 ------ 50</code></pre>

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




