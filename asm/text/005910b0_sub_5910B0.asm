.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6List_c9RemoveAllEv:near
public _sub_5910B0
public loc_5910c0
public loc_5910cf
.text segment byte public use32 'CODE'
_sub_5910B0:
push esi
push edi
mov edi, ecx
mov esi, dword ptr [edi]
test esi, esi
je short loc_5910cf
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5910c0:
lea ecx, [esi + 0Ch]
call near ptr _ZN6List_c9RemoveAllEv
mov esi, dword ptr [esi + 4]
test esi, esi
jne short loc_5910c0
loc_5910cf:
mov ecx, edi
pop edi
pop esi
jmp near ptr _ZN6List_c9RemoveAllEv
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
