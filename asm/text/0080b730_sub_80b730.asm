.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_80b910:near
public sub_80b730
public loc_80b877
public loc_80b88d
public loc_80b904
.text segment byte public use32 'CODE'
sub_80b730:
mov eax, dword ptr [esp + 4]
sub esp, 028h
test eax, eax
push ebx
push ebp
push esi
push edi
je near ptr loc_80b904
mov edi, dword ptr [esp + 040h]
mov ebx, dword ptr [esp + 044h]
mov ecx, ebx
mov eax, dword ptr [edi + 0Ch]
mov esi, dword ptr [edi]
mov dword ptr [esp + 040h], eax
mov edx, dword ptr [edi + 4]
mov eax, 1
mov ebp, dword ptr [edi + 8]
shl eax, cl
mov dword ptr [esp + 010h], ebp
lea ecx, [eax + esi*1]
mov dword ptr [esp + 028h], ecx
lea ecx, [eax + edx*1]
mov dword ptr [esp + 02Ch], ecx
lea ecx, [eax + ebp*1]
mov ebp, dword ptr [esp + 048h]
mov dword ptr [esp + 030h], ecx
mov ecx, dword ptr [esp + 040h]
add eax, ecx
mov ecx, dword ptr [esp + 028h]
mov dword ptr [esp + 034h], eax
mov eax, dword ptr [ebp]
sub ecx, eax
test ecx, ecx
jle near ptr loc_80b904
mov eax, dword ptr [ebp + 4]
mov ecx, dword ptr [esp + 02Ch]
sub ecx, eax
test ecx, ecx
jle near ptr loc_80b904
mov eax, dword ptr [ebp + 8]
mov ecx, dword ptr [esp + 030h]
sub ecx, eax
test ecx, ecx
jle near ptr loc_80b904
mov eax, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [esp + 034h]
sub ecx, eax
test ecx, ecx
jle near ptr loc_80b904
mov eax, dword ptr [ebp + 010h]
mov ecx, esi
sub ecx, eax
mov dword ptr [esp + 044h], eax
jns near ptr loc_80b904
mov eax, dword ptr [ebp + 014h]
mov ecx, edx
sub ecx, eax
mov dword ptr [esp + 048h], eax
jns near ptr loc_80b904
mov eax, dword ptr [ebp + 018h]
mov ecx, dword ptr [esp + 010h]
sub ecx, eax
mov dword ptr [esp + 014h], eax
jns near ptr loc_80b904
mov ecx, dword ptr [ebp + 01Ch]
mov eax, dword ptr [esp + 040h]
sub eax, ecx
jns near ptr loc_80b904
sub esi, dword ptr [ebp]
js short loc_80b877
sub edx, dword ptr [ebp + 4]
js short loc_80b877
mov edx, dword ptr [ebp + 8]
mov eax, dword ptr [esp + 010h]
sub eax, edx
js short loc_80b877
mov edx, dword ptr [ebp + 0Ch]
mov eax, dword ptr [esp + 040h]
sub eax, edx
js short loc_80b877
mov eax, dword ptr [esp + 044h]
mov edx, dword ptr [esp + 028h]
sub eax, edx
js short loc_80b877
mov eax, dword ptr [esp + 048h]
mov edx, dword ptr [esp + 02Ch]
sub eax, edx
js short loc_80b877
mov eax, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 030h]
sub eax, edx
js short loc_80b877
sub ecx, dword ptr [esp + 034h]
js short loc_80b877
mov ecx, dword ptr [esp + 03Ch]
mov eax, dword ptr [esp + 04Ch]
push ecx
push eax
push eax
call near ptr sub_80b910
add esp, 0Ch
pop edi
pop esi
pop ebp
pop ebx
add esp, 028h
ret
loc_80b877:
test ebx, ebx
jle near ptr loc_80b904
mov edx, dword ptr [esp + 03Ch]
dec ebx
xor esi, esi
add edx, 01Ch
mov dword ptr [esp + 03Ch], edx
loc_80b88d:
mov eax, esi
mov ecx, ebx
sar eax, 3
and eax, 1
mov edx, esi
shl eax, cl
mov ecx, dword ptr [edi]
sar edx, 2
and edx, 1
add eax, ecx
mov ecx, ebx
shl edx, cl
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [edi + 4]
add edx, eax
mov eax, esi
sar eax, 1
and eax, 1
mov dword ptr [esp + 01Ch], edx
mov edx, dword ptr [edi + 8]
shl eax, cl
add eax, edx
mov edx, esi
and edx, 1
mov dword ptr [esp + 020h], eax
mov eax, dword ptr [edi + 0Ch]
shl edx, cl
lea ecx, [esp + 018h]
add edx, eax
mov eax, dword ptr [esp + 04Ch]
mov dword ptr [esp + 024h], edx
mov edx, dword ptr [esp + 03Ch]
push eax
push ebp
mov eax, dword ptr [edx]
push ebx
push ecx
push eax
call near ptr sub_80b730
mov ecx, dword ptr [esp + 050h]
add esp, 014h
inc esi
add ecx, 4
cmp esi, 010h
mov dword ptr [esp + 03Ch], ecx
jl short loc_80b88d
loc_80b904:
pop edi
pop esi
pop ebp
pop ebx
add esp, 028h
ret
db 090h,090h,090h,090h
.text ends
end
