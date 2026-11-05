.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_645cb0:near
extern sub_64ac00:near
public CTaskSimpleCarAlign__m1C
public loc_64d6e1
public loc_64d6e7
public loc_64d704
.text segment byte public use32 'CODE'
CTaskSimpleCarAlign__m1C:
push esi
mov esi, ecx
mov al, byte ptr [esi + 8]
test al, al
jne short loc_64d6e1
mov eax, dword ptr [esi + 010h]
test eax, eax
jne short loc_64d6e7
loc_64d6e1:
mov al, 1
pop esi
ret 4
loc_64d6e7:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
jne short loc_64d704
push edi
mov edi, dword ptr [esp + 0Ch]
push edi
mov ecx, esi
call near ptr sub_645cb0
push edi
mov ecx, esi
call near ptr sub_64ac00
pop edi
loc_64d704:
xor al, al
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
