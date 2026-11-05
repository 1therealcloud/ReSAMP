.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming19LoadRequestedModelsEv:near
extern _ZN10CStreaming22LoadAllRequestedModelsEb:near
extern _ZN6CRadar16RemoveMapSectionEii:near
extern _ZN6CRadar17RequestMapSectionEii:near
extern unk_858b34:byte
extern unk_858b3c:byte
extern unk_85f0a0:byte
extern unk_86525c:byte
extern unk_865260:byte
public _ZN12CMenuManager16ProcessStreamingEh
public loc_573d72
public loc_573d90
public loc_573e0b
public loc_573e12
public loc_573e4c
public loc_573e5a
.text segment byte public use32 'CODE'
_ZN12CMenuManager16ProcessStreamingEh:
sub esp, 020h
push ebx
mov ebx, ecx
mov al, byte ptr [ebx + 05Ch]
test al, al
je near ptr loc_573e5a
cmp byte ptr [ebx + 015Dh], 5
jne near ptr loc_573e5a
mov al, byte ptr [ebx + 078h]
test al, al
je near ptr loc_573e5a
mov al, byte ptr [ebx + 05Ah]
test al, al
jne near ptr loc_573e5a
fld dword ptr [ebx + 064h]
push ebp
fmul dword ptr ds:[unk_85f0a0]
push esi
push edi
xor edi, edi
fstp dword ptr [esp + 010h]
mov dword ptr [esp + 024h], edi
fld dword ptr [ebx + 068h]
mov dword ptr [esp + 028h], 0Ch
fsub dword ptr [ebx + 064h]
fstp dword ptr [esp + 01Ch]
fld dword ptr [ebx + 06Ch]
fsub dword ptr [ebx + 064h]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b3c]
fstp dword ptr [esp + 014h]
fld dword ptr ds:[unk_858b34]
fsub dword ptr [esp + 014h]
fstp dword ptr [esp + 018h]
loc_573d72:
fild dword ptr [esp + 024h]
xor esi, esi
mov dword ptr [esp + 024h], esi
mov ebp, 0Ch
fmul dword ptr [esp + 010h]
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp + 02Ch]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_573d90:
fld dword ptr [esp + 02Ch]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jne short loc_573e0b
fild dword ptr [esp + 024h]
fmul dword ptr [esp + 010h]
fadd dword ptr [esp + 020h]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jne short loc_573e0b
lea eax, [edi + 1]
mov dword ptr [esp + 024h], eax
fild dword ptr [esp + 024h]
fmul dword ptr [esp + 010h]
fadd dword ptr [esp + 01Ch]
fld dword ptr [esp + 014h]
fadd dword ptr ds:[unk_865260]
fcompp
fnstsw ax
test ah, 041h
jne short loc_573e0b
lea ecx, [esi + 1]
mov dword ptr [esp + 024h], ecx
fild dword ptr [esp + 024h]
fmul dword ptr [esp + 010h]
fadd dword ptr [esp + 020h]
fld dword ptr [esp + 014h]
fadd dword ptr ds:[unk_86525c]
fcompp
fnstsw ax
test ah, 041h
jne short loc_573e0b
push esi
push edi
call near ptr _ZN6CRadar17RequestMapSectionEii
jmp short loc_573e12
loc_573e0b:
push esi
push edi
call near ptr _ZN6CRadar16RemoveMapSectionEii
loc_573e12:
add esp, 8
inc esi
dec ebp
mov dword ptr [esp + 024h], esi
jne near ptr loc_573d90
mov eax, dword ptr [esp + 028h]
inc edi
dec eax
mov dword ptr [esp + 024h], edi
mov dword ptr [esp + 028h], eax
jne near ptr loc_573d72
mov al, byte ptr [esp + 034h]
test al, al
pop edi
pop esi
pop ebp
jne short loc_573e4c
call near ptr _ZN10CStreaming19LoadRequestedModelsEv
pop ebx
add esp, 020h
ret 4
loc_573e4c:
push 0
call near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
add esp, 4
mov byte ptr [ebx + 05Bh], 0
loc_573e5a:
pop ebx
add esp, 020h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
