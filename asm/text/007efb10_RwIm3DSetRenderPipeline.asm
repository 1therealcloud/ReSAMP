.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
extern unk_c9c078:byte
public _RwIm3DSetRenderPipeline
public loc_7efb39
public loc_7efb4e
public loc_7efb63
public loc_7efb78
public loc_7efb8d
public loc_7efba2
public loc_7efbb7
public loc_7efbdf
public loc_7efbf6
public loc_7efc10
public loc_7efc14
public loc_7efc29
public loc_7efc55
public loc_7efc6d
public loc_7efc99
public loc_7efcb1
public loc_7efccb
public loc_7efccf
public loc_7efce4
public loc_7efd10
public loc_7efd28
public loc_7efd54
public loc_7efd6c
public loc_7efd94
public loc_7efdac
.text segment byte public use32 'CODE'
_RwIm3DSetRenderPipeline:
mov eax, dword ptr [esp + 4]
sub esp, 8
push esi
xor esi, esi
cmp eax, esi
db 0Fh,084h,0BDh,00h,00h,00h ; je 0x7efbdf
mov edx, dword ptr [esp + 014h]
lea ecx, [edx - 1]
cmp ecx, 5
db 0Fh,087h,085h,00h,00h,00h ; ja 0x7efbb7
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x7efd94]
dd offset loc_7efd94
loc_7efb39:
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9c078]
pop esi
mov dword ptr [edx + ecx*1 + 4], eax
add esp, 8
ret
loc_7efb4e:
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9c078]
pop esi
mov dword ptr [edx + ecx*1 + 8], eax
add esp, 8
ret
loc_7efb63:
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9c078]
pop esi
mov dword ptr [edx + ecx*1 + 0Ch], eax
add esp, 8
ret
loc_7efb78:
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9c078]
pop esi
mov dword ptr [edx + ecx*1 + 010h], eax
add esp, 8
ret
loc_7efb8d:
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9c078]
pop esi
mov dword ptr [edx + ecx*1 + 014h], eax
add esp, 8
ret
loc_7efba2:
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9c078]
pop esi
mov dword ptr [edx + ecx*1 + 018h], eax
add esp, 8
ret
loc_7efbb7:
push edx
push 025h
mov dword ptr [esp + 0Ch], 1
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 010h], eax
lea eax, [esp + 0Ch]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
pop esi
add esp, 8
ret
loc_7efbdf:
mov ecx, dword ptr [esp + 014h]
lea eax, [ecx - 1]
cmp eax, 5
db 0Fh,087h,07Dh,01h,00h,00h ; ja 0x7efd6c
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x7efdac]
dd offset loc_7efdac
loc_7efbf6:
mov ecx, dword ptr ds:[unk_c9c078]
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr [ecx + edx*1 + 020h]
cmp eax, esi
je short loc_7efc10
mov dword ptr [ecx + edx*1 + 4], eax
jmp short loc_7efc14
loc_7efc10:
mov dword ptr [ecx + edx*1 + 4], esi
loc_7efc14:
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9c078]
pop esi
mov eax, dword ptr [edx + ecx*1 + 4]
add esp, 8
ret
loc_7efc29:
mov ecx, dword ptr ds:[unk_c9c078]
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr [ecx + edx*1 + 024h]
cmp eax, esi
je short loc_7efc55
mov dword ptr [ecx + edx*1 + 8], eax
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9c078]
pop esi
mov eax, dword ptr [ecx + eax*1 + 8]
add esp, 8
ret
loc_7efc55:
mov dword ptr [ecx + edx*1 + 8], esi
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9c078]
pop esi
mov eax, dword ptr [ecx + eax*1 + 8]
add esp, 8
ret
loc_7efc6d:
mov ecx, dword ptr ds:[unk_c9c078]
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr [ecx + edx*1 + 028h]
cmp eax, esi
je short loc_7efc99
mov dword ptr [ecx + edx*1 + 0Ch], eax
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c9c078]
pop esi
mov eax, dword ptr [eax + edx*1 + 028h]
add esp, 8
ret
loc_7efc99:
mov dword ptr [ecx + edx*1 + 0Ch], esi
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c9c078]
pop esi
mov eax, dword ptr [eax + edx*1 + 028h]
add esp, 8
ret
loc_7efcb1:
mov ecx, dword ptr ds:[unk_c9c078]
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr [ecx + edx*1 + 02Ch]
cmp eax, esi
je short loc_7efccb
mov dword ptr [ecx + edx*1 + 010h], eax
jmp short loc_7efccf
loc_7efccb:
mov dword ptr [ecx + edx*1 + 010h], esi
loc_7efccf:
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9c078]
pop esi
mov eax, dword ptr [edx + ecx*1 + 02Ch]
add esp, 8
ret
loc_7efce4:
mov ecx, dword ptr ds:[unk_c9c078]
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr [ecx + edx*1 + 030h]
cmp eax, esi
je short loc_7efd10
mov dword ptr [ecx + edx*1 + 014h], eax
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9c078]
pop esi
mov eax, dword ptr [ecx + eax*1 + 030h]
add esp, 8
ret
loc_7efd10:
mov dword ptr [ecx + edx*1 + 014h], esi
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9c078]
pop esi
mov eax, dword ptr [ecx + eax*1 + 030h]
add esp, 8
ret
loc_7efd28:
mov ecx, dword ptr ds:[unk_c9c078]
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr [ecx + edx*1 + 034h]
cmp eax, esi
je short loc_7efd54
mov dword ptr [ecx + edx*1 + 018h], eax
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c9c078]
pop esi
mov eax, dword ptr [eax + edx*1 + 034h]
add esp, 8
ret
loc_7efd54:
mov dword ptr [ecx + edx*1 + 018h], esi
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c9c078]
pop esi
mov eax, dword ptr [eax + edx*1 + 034h]
add esp, 8
ret
loc_7efd6c:
push ecx
push 025h
mov dword ptr [esp + 0Ch], 1
call near ptr _Z8_rwerroriz
lea ecx, [esp + 0Ch]
mov dword ptr [esp + 010h], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
pop esi
add esp, 8
ret
loc_7efd94:
dd offset loc_7efb78
dd offset loc_7efb8d
dd offset loc_7efb39
dd offset loc_7efb63
dd offset loc_7efb4e
dd offset loc_7efba2
loc_7efdac:
dd offset loc_7efcb1
dd offset loc_7efce4
dd offset loc_7efbf6
dd offset loc_7efc6d
dd offset loc_7efc29
dd offset loc_7efd28
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
