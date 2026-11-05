.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_RtlUnwind:byte
public RtlUnwind
.text segment byte public use32 'CODE'
RtlUnwind:
jmp dword ptr ds:[__imp_RtlUnwind]
db 0FFh,025h,0Ch,082h,085h,00h,0FFh,025h,08h,082h,085h,00h,0FFh,025h,04h,082h
db 085h,00h,0FFh,025h,00h,082h,085h,00h,0FFh,025h,0FCh,081h,085h,00h,0FFh,025h
db 0F8h,081h,085h,00h,0FFh,025h,0F4h,081h,085h,00h,0FFh,025h,0F0h,081h,085h,00h
db 0FFh,025h,0ECh,081h,085h,00h
.text ends
end
