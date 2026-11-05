.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_72e870:near
public _sub_72EE60
public loc_72eebb
public loc_72eec8
public loc_72eecf
public loc_72eee4
.text segment byte public use32 'CODE'
_sub_72EE60:
mov eax, dword ptr [esp + 4]
test eax, eax
push esi
mov esi, ecx
je short loc_72eee4
mov edx, dword ptr [eax - 010h]
add eax, -010h
mov ecx, 0FFFFFFF0h
sub ecx, edx
add dword ptr [esi + 040h], ecx
push eax
mov ecx, esi
mov byte ptr [eax + 4], 0
call near ptr sub_72e870
mov edx, dword ptr [esi + 038h]
test edx, edx
je short loc_72eebb
mov ecx, dword ptr [eax]
cmp ecx, 0400h
ja short loc_72eebb
shr ecx, 4
imul ecx, ecx, 03Ch
lea ecx, [ecx + edx*1 - 03Ch]
mov edx, dword ptr [ecx + 010h]
mov dword ptr [eax + 010h], edx
mov edx, dword ptr [ecx + 010h]
mov dword ptr [edx + 014h], eax
mov dword ptr [eax + 014h], ecx
mov dword ptr [ecx + 010h], eax
inc dword ptr [ecx + 038h]
pop esi
ret 4
loc_72eebb:
mov esi, dword ptr [esi + 018h]
mov ecx, dword ptr [esi]
mov edx, dword ptr [eax]
cmp ecx, edx
jae short loc_72eecf
mov ecx, edx
loc_72eec8:
mov esi, dword ptr [esi + 010h]
cmp dword ptr [esi], ecx
jb short loc_72eec8
loc_72eecf:
mov esi, dword ptr [esi + 014h]
mov edx, dword ptr [esi + 010h]
mov dword ptr [eax + 010h], edx
mov ecx, dword ptr [esi + 010h]
mov dword ptr [ecx + 014h], eax
mov dword ptr [eax + 014h], esi
mov dword ptr [esi + 010h], eax
loc_72eee4:
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
