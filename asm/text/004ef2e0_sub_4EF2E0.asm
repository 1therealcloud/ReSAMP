.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
public _sub_4EF2E0
public loc_4ef2fb
public loc_4ef306
public loc_4ef349
.text segment byte public use32 'CODE'
_sub_4EF2E0:
push esi
mov esi, ecx
cmp word ptr [esi + 05Eh], 0
push edi
mov di, word ptr [esp + 0Ch]
mov word ptr [esi + 070h], di
jne short loc_4ef349
cmp word ptr [esi + 068h], 0
je short loc_4ef306
loc_4ef2fb:
pop edi
mov word ptr [esi + 05Ch], 0FFFFh
pop esi
ret 0Ch
loc_4ef306:
movsx eax, word ptr [esp + 014h]
movsx ecx, word ptr [esi + 05Ch]
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
mov dword ptr [esp + 0Ch], ecx
fmul dword ptr [esi + 064h]
fiadd dword ptr [esp + 0Ch]
call near ptr __ftol2
cmp ax, di
mov word ptr [esi + 05Ch], ax
jl short loc_4ef349
mov ecx, dword ptr [esp + 010h]
cmp cx, -1
je short loc_4ef2fb
movsx eax, ax
movsx edi, di
cdq
idiv edi
add edx, ecx
mov word ptr [esi + 05Ch], dx
loc_4ef349:
pop edi
pop esi
ret 0Ch
db 090h,090h
.text ends
end
