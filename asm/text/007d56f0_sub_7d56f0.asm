.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aApplicationMustSuppl:byte
extern sub_7d3510:near
public sub_7d56f0
public loc_7d570d
public loc_7d5773
public loc_7d5783
public loc_7d578c
.text segment byte public use32 'CODE'
sub_7d56f0:
mov edx, dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 4]
test edx, edx
push esi
jne short loc_7d570d
push offset aApplicationMustSuppl
push eax
call near ptr sub_7d3510
add esp, 8
pop esi
ret
loc_7d570d:
mov esi, dword ptr [esp + 0Ch]
push ebx
push ebp
mov ebp, dword ptr [eax + 070h]
or ebp, 080h
mov ebx, esi
push edi
mov dword ptr [eax + 070h], ebp
mov ecx, ebp
mov ebp, dword ptr [ebx]
lea edi, [eax + 0138h]
fld qword ptr [esp + 024h]
mov dword ptr [edi], ebp
mov ebp, dword ptr [ebx + 4]
mov dword ptr [edi + 4], ebp
mov bx, word ptr [ebx + 8]
mov byte ptr [eax + 0130h], dl
mov edx, dword ptr [esp + 020h]
mov word ptr [edi + 8], bx
mov edi, edx
neg edi
sbb edi, edi
fstp dword ptr [eax + 0134h]
and edi, 0100h
or edi, ecx
mov dword ptr [eax + 070h], edi
pop edi
pop ebp
pop ebx
test edx, edx
je short loc_7d5773
test byte ptr [eax + 0126h], 2
je short loc_7d5783
pop esi
ret
loc_7d5773:
mov cx, word ptr [esi + 2]
cmp cx, word ptr [esi + 4]
jne short loc_7d578c
cmp cx, word ptr [esi + 6]
jne short loc_7d578c
loc_7d5783:
mov ecx, dword ptr [eax + 068h]
or ch, 8
mov dword ptr [eax + 068h], ecx
loc_7d578c:
pop esi
ret
db 090h,090h
.text ends
end
