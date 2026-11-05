.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN15CAEStreamThread16GetTrackPlayTimeEv
public loc_4f153f
.text segment byte public use32 'CODE'
_ZN15CAEStreamThread16GetTrackPlayTimeEv:
mov al, byte ptr [ecx + 015h]
test al, al
jne short loc_4f153f
mov ecx, dword ptr [ecx + 8]
mov eax, dword ptr [ecx]
jmp dword ptr [eax + 0Ch]
loc_4f153f:
mov eax, 0FFFFFFF8h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
