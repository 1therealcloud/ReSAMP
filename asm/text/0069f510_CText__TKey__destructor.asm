.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdaPv:near
public _CText__TKey__destructor
public loc_69f528
.text segment byte public use32 'CODE'
_CText__TKey__destructor:
push esi
mov esi, ecx
mov eax, dword ptr [esi]
test eax, eax
je short loc_69f528
push eax
call near ptr _ZdaPv
add esp, 4
mov dword ptr [esi], 0
loc_69f528:
mov dword ptr [esi + 4], 0
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
