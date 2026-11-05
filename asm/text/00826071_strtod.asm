.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __errno:near
extern _isspace:near
extern _strlen:near
extern sub_82bf62:near
extern unk_8e39b0:byte
public _strtod
public loc_826083
public loc_826087
public loc_8260b7
public loc_8260ca
public loc_8260dc
public loc_8260ef
public loc_8260f8
public loc_8260fb
.text segment byte public use32 'CODE'
_strtod:
push ebp
mov ebp, esp
sub esp, 020h
push esi
push edi
mov edi, dword ptr [ebp + 8]
movzx eax, byte ptr [edi]
mov esi, edi
jmp short loc_826087
loc_826083:
inc esi
movzx eax, byte ptr [esi]
loc_826087:
push eax
call near ptr _isspace
test eax, eax
pop ecx
jne short loc_826083
push eax
push eax
push esi
call near ptr _strlen
pop ecx
push eax
lea eax, [ebp - 020h]
push esi
push eax
call near ptr sub_82bf62
mov ecx, dword ptr [ebp + 0Ch]
add esp, 014h
test ecx, ecx
je short loc_8260b7
mov edx, dword ptr [eax + 4]
add edx, esi
mov dword ptr [ecx], edx
loc_8260b7:
mov edx, dword ptr [eax]
test dx, 0240h
je short loc_8260ca
test ecx, ecx
fldz
je short loc_8260fb
mov dword ptr [ecx], edi
jmp short loc_8260fb
loc_8260ca:
test dl, 081h
je short loc_8260ef
cmp byte ptr [esi], 02Dh
fld qword ptr ds:[unk_8e39b0]
jne short loc_8260dc
fchs
loc_8260dc:
fstp qword ptr [ebp - 8]
call near ptr __errno
fld qword ptr [ebp - 8]
mov dword ptr [eax], 022h
jmp short loc_8260fb
loc_8260ef:
test dh, 1
je short loc_8260f8
fldz
jmp short loc_8260dc
loc_8260f8:
fld qword ptr [eax + 010h]
loc_8260fb:
pop edi
pop esi
leave
ret
.text ends
end
