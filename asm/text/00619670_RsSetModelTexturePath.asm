.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwImageSetPath:near
extern _psPathGetSeparator:near
extern aTexturesC:byte
public _RsSetModelTexturePath
public loc_6196b0
public loc_6196bb
public loc_6196c9
public loc_619700
public loc_61970e
public loc_619716
.text segment byte public use32 'CODE'
_RsSetModelTexturePath:
sub esp, 0810h
push ebx
push esi
call near ptr _psPathGetSeparator
mov esi, dword ptr [esp + 081Ch]
mov ecx, dword ptr ds:[_RwEngineInstance]
mov bl, al
lea eax, [esp + 018h]
push esi
push eax
call dword ptr [ecx + 0F8h]
mov eax, dword ptr ds:[_RwEngineInstance]
lea edx, [esp + 020h]
push edx
call dword ptr [eax + 0120h]
add esp, 0Ch
dec eax
js short loc_6196c9
mov cl, 02Eh
loc_6196b0:
cmp byte ptr [esp + eax*1 + 018h], cl
je short loc_6196bb
dec eax
jns short loc_6196b0
jmp short loc_6196c9
loc_6196bb:
mov byte ptr [esp + eax*1 + 018h], bl
mov byte ptr [esp + eax*1 + 019h], 03Bh
mov byte ptr [esp + eax*1 + 01Ah], 0
loc_6196c9:
mov edx, dword ptr ds:[_RwEngineInstance]
lea ecx, [esp + 0418h]
push esi
push ecx
call dword ptr [edx + 0F8h]
mov ecx, dword ptr ds:[_RwEngineInstance]
lea eax, [esp + 0420h]
push eax
call dword ptr [ecx + 0120h]
add esp, 0Ch
dec eax
js short loc_619716
jmp short loc_619700
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_619700:
cmp byte ptr [esp + eax*1 + 0418h], bl
je short loc_61970e
dec eax
jns short loc_619700
jmp short loc_619716
loc_61970e:
mov byte ptr [esp + eax*1 + 0419h], 0
loc_619716:
mov ecx, dword ptr ds:[_RwEngineInstance]
movzx edx, bl
push edx
lea eax, [esp + 0Ch]
push offset aTexturesC
push eax
call dword ptr [ecx + 0F0h]
mov ecx, dword ptr ds:[_RwEngineInstance]
lea edx, [esp + 0424h]
push edx
lea eax, [esp + 028h]
push eax
call dword ptr [ecx + 0100h]
mov ecx, dword ptr ds:[_RwEngineInstance]
lea edx, [esp + 01Ch]
push edx
lea eax, [esp + 030h]
push eax
call dword ptr [ecx + 0100h]
lea edx, [esp + 034h]
push edx
call near ptr _RwImageSetPath
add esp, 020h
pop esi
mov eax, 1
pop ebx
add esp, 0810h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
