.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CPickup6RemoveEv:near
extern unk_858c48:byte
extern unk_9788d0:byte
extern unk_97d650:byte
public _ZN8CPickups19RemovePickUpsInAreaEffffff
public loc_456d40
public loc_456dcc
public loc_456dce
.text segment byte public use32 'CODE'
_ZN8CPickups19RemovePickUpsInAreaEffffff:
push ecx
push esi
mov esi, offset unk_9788d0
jmp short loc_456d40
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_456d40:
mov al, byte ptr [esi + 0Ch]
test al, al
je near ptr loc_456dce
movsx eax, word ptr [esi]
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_858c48]
fcom dword ptr [esp + 0Ch]
fnstsw ax
test ah, 1
jne short loc_456dcc
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jp short loc_456dce
movsx ecx, word ptr [esi + 2]
mov dword ptr [esp + 4], ecx
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_858c48]
fcom dword ptr [esp + 014h]
fnstsw ax
test ah, 1
jne short loc_456dcc
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jp short loc_456dce
movsx edx, word ptr [esi + 4]
mov dword ptr [esp + 4], edx
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_858c48]
fcom dword ptr [esp + 01Ch]
fnstsw ax
test ah, 1
jne short loc_456dcc
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 041h
jp short loc_456dce
lea ecx, [esi - 010h]
call near ptr _ZN7CPickup6RemoveEv
jmp short loc_456dce
loc_456dcc:
fstp st(0)
loc_456dce:
add esi, 020h
cmp esi, offset unk_97d650
jl near ptr loc_456d40
pop esi
pop ecx
ret
.text ends
end
