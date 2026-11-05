.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b78e60:byte
public _ZN6CStats28FindMostFavoriteRadioStationEv
public loc_558fb3
public loc_558fbf
public loc_558fca
public loc_558fd5
public loc_558fe1
public loc_558fed
public loc_558ff9
.text segment byte public use32 'CODE'
_ZN6CStats28FindMostFavoriteRadioStationEv:
push esi
push edi
xor ecx, ecx
mov eax, 1
mov edx, 3
mov esi, offset unk_b78e60
loc_558fb3:
mov edi, dword ptr [esi - 4]
cmp edi, ecx
jle short loc_558fbf
mov ecx, edi
lea eax, [edx - 2]
loc_558fbf:
mov edi, dword ptr [esi]
cmp edi, ecx
jle short loc_558fca
mov ecx, edi
lea eax, [edx - 1]
loc_558fca:
mov edi, dword ptr [esi + 4]
cmp edi, ecx
jle short loc_558fd5
mov ecx, edi
mov eax, edx
loc_558fd5:
mov edi, dword ptr [esi + 8]
cmp edi, ecx
jle short loc_558fe1
mov ecx, edi
lea eax, [edx + 1]
loc_558fe1:
mov edi, dword ptr [esi + 0Ch]
cmp edi, ecx
jle short loc_558fed
mov ecx, edi
lea eax, [edx + 2]
loc_558fed:
mov edi, dword ptr [esi + 010h]
cmp edi, ecx
jle short loc_558ff9
mov ecx, edi
lea eax, [edx + 3]
loc_558ff9:
add edx, 6
lea edi, [edx - 2]
add esi, 018h
cmp edi, 0Dh
jl short loc_558fb3
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
