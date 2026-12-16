//
//  CalendarDetailView.swift
//  TennoWatch
//
//  Created by Andrii Bryzhnychenko on 9/17/26.
//

import SwiftUI

struct CalendarDetailView: View {
    let calendar: GameCalendar

    var body: some View {
        ThemedList {
            ForEach(calendar.days, id: \.date) { day in
                Section {
                    ForEach(day.events, id: \.stableID) { event in
                        CalendarEventRowView(event: event)
                    }
                } header: {
                    SectionHeaderLabel(day.date.formatted(date: .abbreviated, time: .omitted))
                }
            }
        }
        .listStyle(.plain)
        .navigationTitle(Strings.WorldState.calendarHeader)
        .inlineNavigationTitle()
    }
}
