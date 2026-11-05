.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CShopping11FindSectionEiPKc:near
public _ZN9CShopping20FindSectionInSectionEiPKcS1_
public loc_49afbd
.text segment byte public use32 'CODE'
_ZN9CShopping20FindSectionInSectionEiPKcS1_:
mov eax, dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 8]
push eax
push esi
call near ptr _ZN9CShopping11FindSectionEiPKc
add esp, 8
test al, al
je short loc_49afbd
mov ecx, dword ptr [esp + 010h]
push ecx
push esi
call near ptr _ZN9CShopping11FindSectionEiPKc
add esp, 8
test al, al
je short loc_49afbd
mov al, 1
pop esi
ret
loc_49afbd:
xor al, al
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
