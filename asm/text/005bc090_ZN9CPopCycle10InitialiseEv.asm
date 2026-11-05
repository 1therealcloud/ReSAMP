.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CFileLoader8LoadLineEi:near
extern _ZN8CFileMgr6SetDirEPKc:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern _ZN9CPopCycle15m_pCurrZoneInfoE:byte
extern __ftol2:near
extern aDDDDDDDDDDDD_0:byte
extern aData:byte
extern aPopcycle_dat:byte
extern currentPopcycleGroup:byte
extern gta_empty_string:byte
extern mode:byte
extern sscanf:near
extern unk_858628:byte
extern unk_c0bc70:byte
extern unk_c0bc74:byte
extern unk_c0bc78:byte
extern unk_c0bc79:byte
extern unk_c0bc7a:byte
extern unk_c0bc7b:byte
extern unk_c0bc7c:byte
extern unk_c0bc7d:byte
extern unk_c0bc7e:byte
extern unk_c0bc7f:byte
extern unk_c0bc80:byte
extern unk_c0bc81:byte
extern unk_c0bc82:byte
extern unk_c0bc83:byte
extern unk_c0bc84:byte
extern unk_c0bc85:byte
extern unk_c0bc86:byte
extern unk_c0bc87:byte
extern unk_c0bc88:byte
extern unk_c0bc89:byte
extern unk_c0de38:byte
extern unk_c0e018:byte
extern unk_c0e1f8:byte
extern unk_c0e3d8:byte
extern unk_c0e5b8:byte
extern unk_c0e798:byte
public _ZN9CPopCycle10InitialiseEv
public loc_5bc0d4
public loc_5bc0e0
public loc_5bc0fe
public loc_5bc110
public loc_5bc114
public loc_5bc121
public loc_5bc12c
public loc_5bc139
public loc_5bc320
public loc_5bc3a0
public loc_5bc3d1
public loc_5bc3e0
public loc_5bc3ef
public loc_5bc3fd
public loc_5bc40c
public loc_5bc41b
public loc_5bc42a
public loc_5bc439
public loc_5bc448
public loc_5bc457
.text segment byte public use32 'CODE'
_ZN9CPopCycle10InitialiseEv:
sub esp, 084h
push ebx
push ebp
push esi
push edi
push offset aData
call near ptr _ZN8CFileMgr6SetDirEPKc
push offset mode
push offset aPopcycle_dat
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov ebx, eax
push offset gta_empty_string
mov dword ptr [esp + 020h], ebx
call near ptr _ZN8CFileMgr6SetDirEPKc
xor edi, edi
add esp, 010h
xor esi, esi
mov dword ptr [esp + 020h], edi
mov dword ptr [esp + 028h], esi
jmp short loc_5bc0e0
loc_5bc0d4:
mov ebx, dword ptr [esp + 010h]
jmp short loc_5bc0e0
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5bc0e0:
mov dword ptr [esp + 018h], edi
mov dword ptr [esp + 02Ch], esi
mov dword ptr [esp + 01Ch], 2
mov dword ptr [esp + 024h], edi
mov dword ptr [esp + 030h], 0Ch
jmp short loc_5bc114
loc_5bc0fe:
mov ebx, dword ptr [esp + 010h]
mov dword ptr [esp + 024h], edi
mov dword ptr [esp + 030h], 0Ch
jmp short loc_5bc114
loc_5bc110:
mov ebx, dword ptr [esp + 010h]
loc_5bc114:
push ebx
call near ptr _ZN11CFileLoader8LoadLineEi
add esp, 4
test eax, eax
je short loc_5bc139
loc_5bc121:
mov cl, byte ptr [eax]
cmp cl, 02Fh
je short loc_5bc12c
test cl, cl
jne short loc_5bc139
loc_5bc12c:
push ebx
call near ptr _ZN11CFileLoader8LoadLineEi
add esp, 4
test eax, eax
jne short loc_5bc121
loc_5bc139:
lea ecx, [esp + 088h]
push ecx
lea edx, [esp + 084h]
push edx
lea ecx, [esp + 080h]
push ecx
lea edx, [esp + 07Ch]
push edx
lea ecx, [esp + 078h]
push ecx
lea edx, [esp + 074h]
push edx
lea ecx, [esp + 070h]
push ecx
lea edx, [esp + 06Ch]
push edx
lea ecx, [esp + 068h]
push ecx
lea edx, [esp + 064h]
push edx
lea ecx, [esp + 060h]
push ecx
lea edx, [esp + 090h]
push edx
lea ecx, [esp + 0B4h]
push ecx
lea edx, [esp + 090h]
push edx
lea ecx, [esp + 0ACh]
push ecx
lea edx, [esp + 070h]
push edx
lea ecx, [esp + 0CCh]
push ecx
lea edx, [esp + 090h]
push edx
lea ecx, [esp + 0B4h]
push ecx
lea edx, [esp + 090h]
push edx
lea ecx, [esp + 0CCh]
push ecx
lea edx, [esp + 090h]
push edx
lea ecx, [esp + 0E8h]
push ecx
lea edx, [esp + 0B0h]
push edx
push offset aDDDDDDDDDDDD_0
push eax
call near ptr sscanf
mov al, byte ptr [esp + 0BCh]
mov cl, byte ptr [esp + 0F8h]
mov dl, byte ptr [esp + 0A4h]
mov byte ptr [edi + unk_c0e798], al
mov al, byte ptr [esp + 0E4h]
mov byte ptr [edi + unk_c0e5b8], cl
mov cl, byte ptr [esp + 0ACh]
mov byte ptr [edi + unk_c0e3d8], dl
mov dl, byte ptr [esp + 0D4h]
mov byte ptr [edi + unk_c0e1f8], al
mov al, byte ptr [esp + 0B4h]
mov byte ptr [edi + unk_c0e018], cl
mov cl, byte ptr [esp + 0F4h]
lea ebp, [esi + unk_c0bc79]
mov byte ptr [edi + unk_c0de38], dl
mov dl, byte ptr [esp + 09Ch]
mov byte ptr [esi + unk_c0bc78], al
mov al, byte ptr [esp + 0DCh]
mov byte ptr [ebp], cl
mov cl, byte ptr [esp + 0C4h]
mov byte ptr [esi + unk_c0bc7a], dl
mov dl, byte ptr [esp + 0ECh]
mov byte ptr [esi + unk_c0bc7b], al
mov al, byte ptr [esp + 0CCh]
mov byte ptr [esi + unk_c0bc7c], cl
mov cl, byte ptr [esp + 0A0h]
add esp, 068h
mov byte ptr [esi + unk_c0bc7d], dl
mov byte ptr [esi + unk_c0bc7e], al
mov byte ptr [esi + unk_c0bc7f], cl
mov dl, byte ptr [esp + 040h]
mov cl, byte ptr [esp + 050h]
mov al, byte ptr [esp + 048h]
mov byte ptr [esi + unk_c0bc80], dl
mov dl, byte ptr [esp + 058h]
mov byte ptr [esi + unk_c0bc82], cl
mov cl, byte ptr [esp + 068h]
mov byte ptr [esi + unk_c0bc81], al
mov al, byte ptr [esp + 060h]
mov byte ptr [esi + unk_c0bc83], dl
mov dl, byte ptr [esp + 070h]
mov byte ptr [esi + unk_c0bc85], cl
mov cl, byte ptr [esp + 080h]
mov byte ptr [esi + unk_c0bc84], al
mov al, byte ptr [esp + 078h]
mov byte ptr [esi + unk_c0bc86], dl
mov dl, byte ptr [esp + 088h]
mov byte ptr [esi + unk_c0bc88], cl
mov byte ptr [esi + unk_c0bc87], al
xor ecx, ecx
mov byte ptr [esi + unk_c0bc89], dl
xor eax, eax
jmp short loc_5bc320
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5bc320:
movzx edi, byte ptr [eax + esi*1 + unk_c0bc79]
movzx edx, byte ptr [eax + esi*1 + unk_c0bc78]
add edx, edi
movzx edi, byte ptr [eax + esi*1 + unk_c0bc7a]
add edx, edi
movzx edi, byte ptr [eax + esi*1 + unk_c0bc7b]
add edx, edi
movzx edi, byte ptr [eax + esi*1 + unk_c0bc7c]
add edx, edi
movzx edi, byte ptr [eax + esi*1 + unk_c0bc7d]
add edx, edi
movzx edi, byte ptr [eax + esi*1 + unk_c0bc7e]
add edx, edi
movzx edi, byte ptr [eax + esi*1 + unk_c0bc80]
add edx, edi
movzx edi, byte ptr [eax + esi*1 + unk_c0bc7f]
add edi, ecx
add eax, 9
cmp eax, 012h
lea ecx, [edi + edx*1]
jl short loc_5bc320
mov dword ptr [esp + 014h], ecx
fild dword ptr [esp + 014h]
xor edi, edi
fdivr dword ptr ds:[unk_858628]
jmp short loc_5bc3a0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5bc3a0:
movzx eax, byte ptr [edi + esi*1 + unk_c0bc78]
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul st(0), st(1)
call near ptr __ftol2
mov byte ptr [edi + esi*1 + unk_c0bc78], al
inc edi
cmp edi, 012h
jl short loc_5bc3a0
xor edx, edx
fstp st(0)
xor eax, eax
xor edi, edi
mov ecx, 2
loc_5bc3d1:
movzx ebx, byte ptr [ebp - 1]
add edx, ebx
cmp ebx, eax
jl short loc_5bc3e0
mov eax, ebx
lea edi, [ecx - 2]
loc_5bc3e0:
movzx ebx, byte ptr [ebp]
add edx, ebx
cmp ebx, eax
jl short loc_5bc3ef
mov eax, ebx
lea edi, [ecx - 1]
loc_5bc3ef:
movzx ebx, byte ptr [ebp + 1]
add edx, ebx
cmp ebx, eax
jl short loc_5bc3fd
mov eax, ebx
mov edi, ecx
loc_5bc3fd:
movzx ebx, byte ptr [ebp + 2]
add edx, ebx
cmp ebx, eax
jl short loc_5bc40c
mov eax, ebx
lea edi, [ecx + 1]
loc_5bc40c:
movzx ebx, byte ptr [ebp + 3]
add edx, ebx
cmp ebx, eax
jl short loc_5bc41b
mov eax, ebx
lea edi, [ecx + 2]
loc_5bc41b:
movzx ebx, byte ptr [ebp + 4]
add edx, ebx
cmp ebx, eax
jl short loc_5bc42a
mov eax, ebx
lea edi, [ecx + 3]
loc_5bc42a:
movzx ebx, byte ptr [ebp + 5]
add edx, ebx
cmp ebx, eax
jl short loc_5bc439
mov eax, ebx
lea edi, [ecx + 4]
loc_5bc439:
movzx ebx, byte ptr [ebp + 6]
add edx, ebx
cmp ebx, eax
jl short loc_5bc448
mov eax, ebx
lea edi, [ecx + 5]
loc_5bc448:
movzx ebx, byte ptr [ebp + 7]
add edx, ebx
cmp ebx, eax
jl short loc_5bc457
mov eax, ebx
lea edi, [ecx + 6]
loc_5bc457:
add ecx, 9
lea ebx, [ecx - 2]
add ebp, 9
cmp ebx, 012h
jl near ptr loc_5bc3d1
mov bl, byte ptr [esi + edi*1 + unk_c0bc78]
mov eax, dword ptr [esp + 030h]
mov cl, 064h
sub cl, dl
add bl, cl
mov byte ptr [esi + edi*1 + unk_c0bc78], bl
mov edi, dword ptr [esp + 024h]
add edi, 028h
add esi, 02D0h
dec eax
mov dword ptr [esp + 024h], edi
mov dword ptr [esp + 030h], eax
jne near ptr loc_5bc110
mov esi, dword ptr [esp + 02Ch]
mov edi, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 01Ch]
add esi, 0168h
add edi, 014h
dec eax
mov dword ptr [esp + 02Ch], esi
mov dword ptr [esp + 018h], edi
mov dword ptr [esp + 01Ch], eax
jne near ptr loc_5bc0fe
mov esi, dword ptr [esp + 028h]
mov edi, dword ptr [esp + 020h]
add esi, 012h
inc edi
cmp esi, 0168h
mov dword ptr [esp + 020h], edi
mov dword ptr [esp + 028h], esi
jl near ptr loc_5bc0d4
mov edx, dword ptr [esp + 010h]
xor eax, eax
push edx
mov dword ptr ds:[unk_c0bc74], eax
mov dword ptr ds:[unk_c0bc70], eax
mov dword ptr ds:[_ZN9CPopCycle15m_pCurrZoneInfoE], eax
mov dword ptr ds:[currentPopcycleGroup], 0FFFFFFFFh
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
pop edi
pop esi
pop ebp
pop ebx
add esp, 084h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
