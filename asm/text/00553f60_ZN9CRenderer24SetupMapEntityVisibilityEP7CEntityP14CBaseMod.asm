.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity13GetIsOnScreenEv:near
extern _ZN7CEntity16IsEntityOccludedEv:near
extern _ZN9CRenderer16ms_fFarClipPlaneE:byte
extern _ZN9CRenderer18ms_lowLodDistScaleE:byte
extern _ZN9CRenderer21AddEntityToRenderListEP7CEntityf:near
extern _ZN9CRenderer24ms_bRenderOutsideTunnelsE:byte
extern fTrainPlaneLODDistance:byte
extern g_blendDist_:byte
extern sub_553710:near
extern unk_85862c:byte
extern unk_858b40:byte
extern unk_863e0c:byte
extern unk_b6f118:byte
extern unk_b745c0:byte
public _ZN9CRenderer24SetupMapEntityVisibilityEP7CEntityP14CBaseModelInfofb
public loc_553fa7
public loc_553fab
public loc_553fc7
public loc_553fdc
public loc_553ff4
public loc_554013
public loc_554015
public loc_554028
public loc_554072
public loc_5540a4
public loc_5540d5
public loc_5540db
public loc_5540ea
public loc_5540fe
public loc_554104
public loc_55410d
public loc_55411b
public loc_55412d
public loc_55416b
public loc_5541b5
public loc_5541c9
public loc_5541d7
public loc_5541e6
public loc_554221
.text segment byte public use32 'CODE'
_ZN9CRenderer24SetupMapEntityVisibilityEP7CEntityP14CBaseModelInfofb:
push ebp
push esi
mov esi, dword ptr [esp + 0Ch]
mov ebp, dword ptr [esi + 030h]
push edi
mov edi, dword ptr [esp + 014h]
mov eax, dword ptr [edi + 014h]
fld dword ptr [eax + 024h]
mov edx, dword ptr [edi + 01Ch]
fadd dword ptr ds:[_ZN9CRenderer16ms_fFarClipPlaneE]
fld dword ptr ds:[unk_b6f118]
mov dword ptr [esp + 010h], 041A00000h
fmul dword ptr [edi + 018h]
fst dword ptr [esp + 014h]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_553fa7
mov ecx, dword ptr [esp + 014h]
fstp st(0)
mov dword ptr [esp + 014h], ecx
jmp short loc_553fab
loc_553fa7:
fstp dword ptr [esp + 014h]
loc_553fab:
mov ecx, dword ptr [esi + 01Ch]
test ecx, ecx
js short loc_553fdc
mov al, byte ptr ds:[unk_b745c0]
test al, al
jne short loc_553fc7
test ecx, 040000000h
jne near ptr loc_5540fe
loc_553fc7:
mov al, byte ptr ds:[_ZN9CRenderer24ms_bRenderOutsideTunnelsE]
test al, al
jne short loc_553fdc
test ecx, 040000000h
je near ptr loc_5540fe
loc_553fdc:
test ebp, ebp
jne short loc_554028
fld dword ptr [edi + 018h]
fcom dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jnp short loc_553ff4
fstp st(0)
fld dword ptr [esp + 014h]
loc_553ff4:
fcom dword ptr ds:[fTrainPlaneLODDistance]
fnstsw ax
test ah, 041h
jne short loc_554013
fmul dword ptr ds:[unk_863e0c]
fadd dword ptr ds:[unk_85862c]
fstp dword ptr [esp + 010h]
jmp short loc_554015
loc_554013:
fstp st(0)
loc_554015:
test ch, 1
je short loc_554028
fld dword ptr ds:[_ZN9CRenderer18ms_lowLodDistScaleE]
fmul dword ptr [esp + 014h]
fstp dword ptr [esp + 014h]
loc_554028:
test edx, edx
jne short loc_554072
test ebp, ebp
je near ptr loc_55412d
cmp byte ptr [ebp + 034h], 1
jbe near ptr loc_55412d
fld dword ptr [esp + 010h]
fadd dword ptr [esp + 018h]
fsub dword ptr ds:[g_blendDist_]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp near ptr loc_55412d
mov edx, dword ptr [esp + 018h]
push edx
push esi
call near ptr sub_553710
add esp, 8
pop edi
pop esi
mov eax, 3
pop ebp
ret
loc_554072:
fld dword ptr [esp + 010h]
fadd dword ptr [esp + 018h]
fsub dword ptr ds:[g_blendDist_]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp near ptr loc_55412d
mov eax, dword ptr [esi + 018h]
test eax, eax
jne short loc_5540a4
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 01Ch]
mov eax, dword ptr [esi + 018h]
test eax, eax
je short loc_5540fe
loc_5540a4:
mov al, byte ptr [esi + 01Ch]
test al, al
jns short loc_5540fe
mov ecx, esi
call near ptr _ZN7CEntity13GetIsOnScreenEv
test al, al
je short loc_55410d
mov ecx, esi
call near ptr _ZN7CEntity16IsEntityOccludedEv
test al, al
jne short loc_55410d
mov cl, byte ptr [edi + 0Ch]
mov al, 0FFh
db 03Ah,0C8h ; cmp cl, al
mov ecx, dword ptr [esi + 01Ch]
je short loc_5540d5
or ecx, 08000h
jmp short loc_5540db
loc_5540d5:
and ecx, 0FFFF7FFFh
loc_5540db:
test ebp, ebp
mov dword ptr [esi + 01Ch], ecx
je short loc_554104
cmp byte ptr [edi + 0Ch], al
jne short loc_5540ea
inc byte ptr [ebp + 035h]
loc_5540ea:
db 080h,07Dh,034h,01h ; cmp byte ptr [ebp + 0x34], 1
jbe short loc_554104
db 08Bh,04Ch,024h,018h ; mov ecx, dword ptr [esp + 0x18]
db 051h ; push ecx
db 056h ; push esi
call near ptr sub_553710
db 083h,0C4h,08h ; add esp, 8
loc_5540fe:
db 05Fh ; pop edi
db 05Eh ; pop esi
db 033h,0C0h ; xor eax, eax
db 05Dh ; pop ebp
db 0C3h ; ret 
loc_554104:
db 05Fh ; pop edi
db 05Eh ; pop esi
db 0B8h,01h,00h,00h,00h ; mov eax, 1
db 05Dh ; pop ebp
db 0C3h ; ret 
loc_55410d:
db 033h,0C0h ; xor eax, eax
db 066h,08Bh,047h,012h ; mov ax, word ptr [edi + 0x12]
db 0A8h,01h ; test al, 1
jne short loc_55411b
db 0C6h,047h,0Ch,0FFh ; mov byte ptr [edi + 0xc], 0xff
loc_55411b:
db 025h,0FEh,0FFh,00h,00h ; and eax, 0xfffe
db 066h,089h,047h,012h ; mov word ptr [edi + 0x12], ax
db 05Fh ; pop edi
db 05Eh ; pop esi
db 0B8h,02h,00h,00h,00h ; mov eax, 2
db 05Dh ; pop ebp
db 0C3h ; ret 
loc_55412d:
db 0F7h,0C1h,00h,00h,08h,00h ; test ecx, 0x80000
jne short loc_5540fe
db 085h,0D2h ; test edx, edx
je near ptr loc_5541e6
db 0D9h,044h,024h,018h ; fld dword ptr [esp + 0x18]
db 0D8h,025h ; fsub dword ptr [0x858ba4]
dd offset g_blendDist_
db 0D8h,05Ch,024h,014h ; fcomp dword ptr [esp + 0x14]
db 0DFh,0E0h ; fnstsw ax
db 0F6h,0C4h,05h ; test ah, 5
jp near ptr loc_5541e6
db 08Bh,046h,018h ; mov eax, dword ptr [esi + 0x18]
db 085h,0C0h ; test eax, eax
jne short loc_55416b
db 08Bh,016h ; mov edx, dword ptr [esi]
db 08Bh,0CEh ; mov ecx, esi
call dword ptr [edx + 01Ch]
db 08Bh,046h,018h ; mov eax, dword ptr [esi + 0x18]
db 085h,0C0h ; test eax, eax
je short loc_5540fe
loc_55416b:
db 08Ah,046h,01Ch ; mov al, byte ptr [esi + 0x1c]
db 084h,0C0h ; test al, al
jns short loc_5540fe
db 08Bh,0CEh ; mov ecx, esi
call near ptr _ZN7CEntity13GetIsOnScreenEv
db 084h,0C0h ; test al, al
je short loc_5541c9
db 08Bh,0CEh ; mov ecx, esi
call near ptr _ZN7CEntity16IsEntityOccludedEv
db 084h,0C0h ; test al, al
jne short loc_5541c9
db 08Bh,056h,01Ch ; mov edx, dword ptr [esi + 0x1c]
db 08Bh,046h,030h ; mov eax, dword ptr [esi + 0x30]
db 081h,0CAh,00h,080h,00h,00h ; or edx, 0x8000
db 085h,0C0h ; test eax, eax
db 089h,056h,01Ch ; mov dword ptr [esi + 0x1c], edx
je short loc_5541b5
db 080h,078h,034h,01h ; cmp byte ptr [eax + 0x34], 1
jbe short loc_5541b5
db 08Bh,044h,024h,018h ; mov eax, dword ptr [esp + 0x18]
db 050h ; push eax
db 056h ; push esi
call near ptr sub_553710
db 083h,0C4h,08h ; add esp, 8
db 05Fh ; pop edi
db 05Eh ; pop esi
db 033h,0C0h ; xor eax, eax
db 05Dh ; pop ebp
db 0C3h ; ret 
loc_5541b5:
db 08Bh,04Ch,024h,018h ; mov ecx, dword ptr [esp + 0x18]
db 051h ; push ecx
db 056h ; push esi
call near ptr _ZN9CRenderer21AddEntityToRenderListEP7CEntityf
db 083h,0C4h,08h ; add esp, 8
db 05Fh ; pop edi
db 05Eh ; pop esi
db 033h,0C0h ; xor eax, eax
db 05Dh ; pop ebp
db 0C3h ; ret 
loc_5541c9:
db 033h,0C0h ; xor eax, eax
db 066h,08Bh,047h,012h ; mov ax, word ptr [edi + 0x12]
db 0A8h,01h ; test al, 1
jne short loc_5541d7
db 0C6h,047h,0Ch,0FFh ; mov byte ptr [edi + 0xc], 0xff
loc_5541d7:
db 025h,0FEh,0FFh,00h,00h ; and eax, 0xfffe
db 066h,089h,047h,012h ; mov word ptr [edi + 0x12], ax
db 05Fh ; pop edi
db 05Eh ; pop esi
db 033h,0C0h ; xor eax, eax
db 05Dh ; pop ebp
db 0C3h ; ret 
loc_5541e6:
db 0D9h,044h,024h,018h ; fld dword ptr [esp + 0x18]
db 0D8h,025h ; fsub dword ptr [0x858b40]
dd offset unk_858b40
db 0D8h,05Ch,024h,014h ; fcomp dword ptr [esp + 0x14]
db 0DFh,0E0h ; fnstsw ax
db 0F6h,0C4h,05h ; test ah, 5
jp near ptr loc_5540fe
db 08Ah,044h,024h,01Ch ; mov al, byte ptr [esp + 0x1c]
db 084h,0C0h ; test al, al
je near ptr loc_5540fe
db 084h,0C9h ; test cl, cl
jns near ptr loc_5540fe
db 08Bh,046h,018h ; mov eax, dword ptr [esi + 0x18]
db 085h,0C0h ; test eax, eax
jne short loc_554221
db 08Bh,016h ; mov edx, dword ptr [esi]
db 08Bh,0CEh ; mov ecx, esi
call dword ptr [edx + 01Ch]
loc_554221:
db 05Fh ; pop edi
db 05Eh ; pop esi
db 0B8h,03h,00h,00h,00h ; mov eax, 3
db 05Dh ; pop ebp
db 0C3h ; ret 
db 090h,090h,090h,090h,090h,090h
.text ends
end
