.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_49d400:near
public CTask_86DF98__m28
public loc_631907
.text segment byte public use32 'CODE'
CTask_86DF98__m28:
push esi
mov esi, ecx
call near ptr sub_49d400
test al, al
jne short loc_631907
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [esp + 8]
mov eax, dword ptr [ecx]
push 0
push 0
push edx
call dword ptr [eax + 018h]
test al, al
je short loc_631907
xor eax, eax
pop esi
ret 4
loc_631907:
mov eax, dword ptr [esi + 8]
pop esi
ret 4
db 090h,090h
.text ends
end
