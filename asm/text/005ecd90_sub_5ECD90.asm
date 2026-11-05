.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern sub_5ecb30:near
public _sub_5ECD90
public loc_5ecdac
public loc_5ecdc0
.text segment byte public use32 'CODE'
_sub_5ECD90:
mov eax, dword ptr [esp + 4]
push esi
mov esi, ecx
xor ecx, ecx
cmp eax, ecx
mov dword ptr [esi + 4], ecx
mov dword ptr [esi + 8], ecx
mov dword ptr [esi + 0Ch], ecx
jne short loc_5ecdac
xor al, al
pop esi
ret 4
loc_5ecdac:
cmp eax, 0CCCCCCCh
jbe short loc_5ecdc0
mov ecx, esi
call near ptr sub_5ecb30
mov al, 1
pop esi
ret 4
loc_5ecdc0:
push edi
lea edi, [eax + eax*4]
shl edi, 2
push edi
call near ptr _Znwj
add edi, eax
add esp, 4
mov dword ptr [esi + 0Ch], edi
mov dword ptr [esi + 4], eax
mov dword ptr [esi + 8], eax
pop edi
mov al, 1
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
