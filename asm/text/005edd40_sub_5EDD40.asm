.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5ecf10:near
public _sub_5EDD40
public loc_5edd5b
public loc_5edd5f
public loc_5edd66
.text segment byte public use32 'CODE'
_sub_5EDD40:
mov edx, dword ptr [esp + 8]
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 4]
test ecx, ecx
push edi
je short loc_5edd5b
mov eax, dword ptr [esi + 8]
sub eax, ecx
sar eax, 2
test eax, eax
jne short loc_5edd5f
loc_5edd5b:
xor edi, edi
jmp short loc_5edd66
loc_5edd5f:
mov edi, edx
sub edi, ecx
sar edi, 2
loc_5edd66:
mov eax, dword ptr [esp + 014h]
push eax
push 1
push ecx
mov eax, esp
mov ecx, esi
mov dword ptr [eax], edx
call near ptr sub_5ecf10
mov ecx, dword ptr [esi + 4]
mov eax, dword ptr [esp + 0Ch]
lea edx, [ecx + edi*4]
pop edi
mov dword ptr [eax], edx
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h
.text ends
end
