.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _CAudioFileWindowsMedia__getSamplingRate
public loc_502abe
.text segment byte public use32 'CODE'
_CAudioFileWindowsMedia__getSamplingRate:
mov al, byte ptr [ecx + 8]
test al, al
je short loc_502abe
mov eax, dword ptr [ecx + 020028h]
ret
loc_502abe:
or eax, 0FFFFFFFFh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
