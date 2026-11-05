.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8COctTree8ms_levelE:byte
extern octTreePool:byte
extern unk_bc12d4:byte
extern unk_bc12d8:byte
extern unk_bc12e8:byte
public _ZN8COctTree10ReduceTreeEv
public loc_5a7070
public loc_5a708d
public loc_5a7098
public loc_5a70a8
public loc_5a70ce
public loc_5a70da
public loc_5a70e0
.text segment byte public use32 'CODE'
_ZN8COctTree10ReduceTreeEv:
sub esp, 8
mov al, byte ptr [ecx + 8]
push ebx
push ebp
xor ebx, ebx
xor ebp, ebp
cmp al, 1
mov dword ptr [esp + 0Ch], ecx
je near ptr loc_5a70e0
mov eax, dword ptr ds:[_ZN8COctTree8ms_levelE]
push esi
inc eax
push edi
mov dword ptr ds:[_ZN8COctTree8ms_levelE], eax
lea edi, [ecx + 0Ah]
mov dword ptr [esp + 010h], 8
loc_5a7070:
mov ax, word ptr [edi]
test ax, ax
jl short loc_5a70a8
mov ecx, dword ptr ds:[unk_bc12e8]
movsx eax, ax
mov dl, byte ptr [ecx + eax*1]
inc ebp
test dl, dl
jns short loc_5a708d
xor esi, esi
jmp short loc_5a7098
loc_5a708d:
lea edx, [eax + eax*4]
mov eax, dword ptr ds:[octTreePool]
lea esi, [eax + edx*8]
loc_5a7098:
mov ecx, esi
call near ptr _ZN8COctTree10ReduceTreeEv
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [esp + 014h]
add ebx, eax
loc_5a70a8:
mov eax, dword ptr [esp + 010h]
add edi, 2
dec eax
mov dword ptr [esp + 010h], eax
jne short loc_5a7070
cmp ebp, 2
pop edi
pop esi
jl short loc_5a70da
cmp ebx, dword ptr ds:[unk_bc12d4]
jl short loc_5a70ce
mov eax, dword ptr ds:[unk_bc12d8]
test eax, eax
jne short loc_5a70da
loc_5a70ce:
mov dword ptr ds:[unk_bc12d4], ebx
mov dword ptr ds:[unk_bc12d8], ecx
loc_5a70da:
dec dword ptr ds:[_ZN8COctTree8ms_levelE]
loc_5a70e0:
pop ebp
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
