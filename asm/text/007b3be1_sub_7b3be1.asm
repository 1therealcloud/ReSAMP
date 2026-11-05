.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern _Znwj:near
extern sub_7b25ab:near
public sub_7b3be1
public loc_7b3c27
public loc_7b3c65
public loc_7b3c9b
public loc_7b3cbe
public loc_7b3cd7
.text segment byte public use32 'CODE'
sub_7b3be1:
push ebx
mov ebx, ecx
test byte ptr [ebx + 034h], 1
push ebp
je near ptr loc_7b3cbe
cmp dword ptr [ebx + 0B8h], 0
je near ptr loc_7b3cbe
mov eax, dword ptr [ebx + 0C0h]
cmp dword ptr [ebx + 0BCh], eax
jb short loc_7b3c65
lea eax, [eax + eax*2]
shl eax, 4
push eax
call near ptr _Znwj
mov ebp, eax
test ebp, ebp
pop ecx
jne short loc_7b3c27
mov eax, 08007000Eh
jmp near ptr loc_7b3cd7
loc_7b3c27:
mov eax, dword ptr [ebx + 0BCh]
lea ecx, [eax + eax*2]
shl ecx, 3
push esi
mov esi, dword ptr [ebx + 0B8h]
mov eax, ecx
push edi
shr ecx, 2
mov edi, ebp
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
push dword ptr [ebx + 0B8h]
call near ptr _ZdlPv
shl dword ptr [ebx + 0C0h], 1
pop ecx
pop edi
mov dword ptr [ebx + 0B8h], ebp
pop esi
loc_7b3c65:
mov eax, dword ptr [ebx + 0BCh]
mov ecx, dword ptr [ebx + 0B8h]
mov edx, dword ptr [ebx + 09Ch]
lea eax, [eax + eax*2]
mov dword ptr [ecx + eax*8], edx
mov ecx, dword ptr [ebx + 0A4h]
mov eax, dword ptr [ebx + 0BCh]
mov edx, dword ptr [ebx + 0B8h]
shl ecx, 2
lea eax, [eax + eax*2]
mov dword ptr [edx + eax*8 + 4], ecx
xor ecx, ecx
loc_7b3c9b:
mov eax, dword ptr [ebx + 0BCh]
mov edx, dword ptr [ebx + 0B8h]
lea eax, [eax + eax*2]
lea eax, [ecx + eax*2]
or dword ptr [edx + eax*4 + 8], 0FFFFFFFFh
inc ecx
cmp ecx, 4
jb short loc_7b3c9b
inc dword ptr [ebx + 0BCh]
loc_7b3cbe:
mov eax, dword ptr [ebx + 0A4h]
push dword ptr [esp + 0Ch]
mov ecx, ebx
mov dword ptr [ebx + 0ACh], eax
call near ptr sub_7b25ab
xor eax, eax
loc_7b3cd7:
pop ebp
pop ebx
ret 4
.text ends
end
