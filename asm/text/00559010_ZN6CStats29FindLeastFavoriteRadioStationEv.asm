.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b78e5c:byte
extern unk_b78e60:byte
public _ZN6CStats29FindLeastFavoriteRadioStationEv
public loc_559027
public loc_559033
public loc_55903e
public loc_559049
public loc_559055
public loc_559061
public loc_55906d
.text segment byte public use32 'CODE'
_ZN6CStats29FindLeastFavoriteRadioStationEv:
mov ecx, dword ptr ds:[unk_b78e5c]
push esi
push edi
mov eax, 1
mov edx, 3
mov esi, offset unk_b78e60
loc_559027:
mov edi, dword ptr [esi - 4]
cmp edi, ecx
jge short loc_559033
mov ecx, edi
lea eax, [edx - 2]
loc_559033:
mov edi, dword ptr [esi]
cmp edi, ecx
jge short loc_55903e
mov ecx, edi
lea eax, [edx - 1]
loc_55903e:
mov edi, dword ptr [esi + 4]
cmp edi, ecx
jge short loc_559049
mov ecx, edi
mov eax, edx
loc_559049:
mov edi, dword ptr [esi + 8]
cmp edi, ecx
jge short loc_559055
mov ecx, edi
lea eax, [edx + 1]
loc_559055:
mov edi, dword ptr [esi + 0Ch]
cmp edi, ecx
jge short loc_559061
mov ecx, edi
lea eax, [edx + 2]
loc_559061:
mov edi, dword ptr [esi + 010h]
cmp edi, ecx
jge short loc_55906d
mov ecx, edi
lea eax, [edx + 3]
loc_55906d:
add edx, 6
lea edi, [edx - 2]
add esi, 018h
cmp edi, 0Dh
jl short loc_559027
pop edi
pop esi
ret
db 090h,090h
.text ends
end
