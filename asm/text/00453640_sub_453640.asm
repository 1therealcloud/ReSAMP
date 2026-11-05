.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _sub_453370:near
public _sub_453640
public loc_453660
public loc_453687
public loc_45368d
.text segment byte public use32 'CODE'
_sub_453640:
mov eax, dword ptr [esp + 4]
push esi
mov esi, dword ptr [eax]
test esi, esi
je short loc_45368d
mov cx, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
push ebp
mov ebp, dword ptr [esp + 010h]
push edi
mov edi, dword ptr [esp + 018h]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_453660:
mov eax, dword ptr [esi]
cmp word ptr [eax + 02Ch], cx
mov esi, dword ptr [esi + 4]
je short loc_453687
test byte ptr [eax + 01Ch], 1
je short loc_453687
push edi
push ebp
push eax
mov word ptr [eax + 02Ch], cx
call near ptr _sub_453370
mov cx, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
add esp, 0Ch
loc_453687:
test esi, esi
jne short loc_453660
pop edi
pop ebp
loc_45368d:
pop esi
ret
db 090h
.text ends
end
