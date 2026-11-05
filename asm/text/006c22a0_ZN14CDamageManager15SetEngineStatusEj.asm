.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN14CDamageManager15SetEngineStatusEj
public loc_6c22b2
.text segment byte public use32 'CODE'
_ZN14CDamageManager15SetEngineStatusEj:
mov eax, dword ptr [esp + 4]
cmp eax, 0FAh
jbe short loc_6c22b2
mov byte ptr [ecx + 4], 0FAh
ret 4
loc_6c22b2:
mov byte ptr [ecx + 4], al
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
