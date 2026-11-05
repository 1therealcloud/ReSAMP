.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
extern unk_c97900:byte
extern unk_c9b920:byte
public _RtAnimRegisterInterpolationScheme
public loc_7ccd60
public loc_7ccd6c
public loc_7ccd90
public loc_7ccdb8
.text segment byte public use32 'CODE'
_RtAnimRegisterInterpolationScheme:
mov eax, dword ptr ds:[unk_c97900]
sub esp, 8
cmp eax, 010h
push esi
push edi
jge short loc_7ccdb8
mov esi, dword ptr [esp + 014h]
xor ecx, ecx
test eax, eax
jle short loc_7ccd6c
mov edi, dword ptr [esi]
mov edx, offset unk_c9b920
loc_7ccd60:
cmp dword ptr [edx], edi
je short loc_7ccd90
inc ecx
add edx, 030h
cmp ecx, eax
jl short loc_7ccd60
loc_7ccd6c:
lea edi, [eax + eax*2]
mov ecx, 0Ch
shl edi, 4
add edi, offset unk_c9b920
inc eax
rep movsd
pop edi
mov dword ptr ds:[unk_c97900], eax
pop esi
mov eax, 1
add esp, 8
ret
loc_7ccd90:
push 0
mov dword ptr [esp + 0Ch], 01B7h
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 010h], eax
lea eax, [esp + 0Ch]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor eax, eax
pop edi
pop esi
add esp, 8
ret
loc_7ccdb8:
push 1
mov dword ptr [esp + 0Ch], 01B7h
call near ptr _Z8_rwerroriz
lea ecx, [esp + 0Ch]
mov dword ptr [esp + 010h], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor eax, eax
pop edi
pop esi
add esp, 8
ret
.text ends
end
