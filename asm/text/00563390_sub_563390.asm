.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
public _sub_563390
public loc_5633a1
public loc_5633bd
public loc_5633c1
.text segment byte public use32 'CODE'
_sub_563390:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax]
test eax, eax
je short loc_5633c1
mov dx, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
loc_5633a1:
mov ecx, dword ptr [eax]
cmp word ptr [ecx + 02Ch], dx
mov eax, dword ptr [eax + 4]
je short loc_5633bd
test byte ptr [ecx + 01Ch], 1
je short loc_5633bd
mov word ptr [ecx + 02Ch], dx
mov dx, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
loc_5633bd:
test eax, eax
jne short loc_5633a1
loc_5633c1:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
