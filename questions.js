window.SURVEY_Q = {
  dept:{c:'--red',t:'Bộ phận',o:['Media','Content','Design','Account','HR','Sale']},
  freq:{c:'--blue',t:'Tần suất sử dụng',o:['Hằng ngày','Vài lần mỗi tuần','Vài lần mỗi tháng','Hầu như không dùng']},
  uses:{c:'--amber',t:'Mục đích sử dụng',o:['Viết caption, bài đăng mạng xã hội','Lên ý tưởng chiến dịch, concept','Viết kịch bản video','Tạo, chỉnh sửa hình ảnh','Nghiên cứu thị trường, đối thủ','Viết proposal, báo cáo cho khách hàng','Phân tích số liệu quảng cáo','Viết content SEO, website','Email & giao tiếp','Dịch thuật','Khác']},
  saved:{c:'--green',t:'Thời gian tiết kiệm mỗi tuần',o:['Không đáng kể','Dưới 1 giờ','1–3 giờ','3–5 giờ','Trên 5 giờ']},
  rate:{c:'--red',t:'Mức hài lòng',o:['1','2','3','4','5']}
};
window.esc = s => String(s ?? '').replace(/[&<>"']/g, c => ({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
