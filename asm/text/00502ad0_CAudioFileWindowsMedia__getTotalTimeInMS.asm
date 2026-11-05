.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _CAudioFileWindowsMedia__getTotalTimeInMS
public loc_502ade
.text segment byte public use32 'CODE'
_CAudioFileWindowsMedia__getTotalTimeInMS:
mov al, byte ptr [ecx + 8]
test al, al
je short loc_502ade
mov eax, dword ptr [ecx + 02002Ch]
ret
loc_502ade:
or eax, 0FFFFFFFFh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
