.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_785b11:near
extern sub_78a332:near
extern sub_78cb70:near
public sub_79092d
public loc_790947
public loc_790984
public loc_790998
.text segment byte public use32 'CODE'
sub_79092d:
mov eax, dword ptr [esp + 4]
push esi
mov esi, ecx
and dword ptr [esi + 03Ch], 0
and dword ptr [esi + 040h], 0
and dword ptr [esi + 044h], 0
test eax, eax
je short loc_790947
and dword ptr [eax], 0
loc_790947:
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 014h]
test eax, eax
jl short loc_790998
mov ecx, esi
call near ptr sub_785b11
test eax, eax
jl short loc_790998
mov ecx, esi
call near ptr sub_78a332
test eax, eax
jl short loc_790998
mov ecx, esi
call near ptr sub_78cb70
test eax, eax
jl short loc_790998
test byte ptr [esi + 034h], 8
jne short loc_790984
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 018h]
test eax, eax
jl short loc_790998
loc_790984:
mov eax, dword ptr [esi]
mov ecx, esi
mov dword ptr [esi + 03Ch], 1
call dword ptr [eax + 01Ch]
test eax, eax
jl short loc_790998
xor eax, eax
loc_790998:
pop esi
ret 8
.text ends
end
