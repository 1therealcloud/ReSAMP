.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern GridRefList:byte
extern _ZN11CFileLoader8LoadLineEi:near
extern _ZN8CFileMgr6SetDirEPKc:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern aCDS:byte
extern aDataGridref_da:byte
extern gta_empty_string:byte
extern mode:byte
extern sscanf:near
extern sub_836c58:near
public _ZN8CGridRef4InitEv
public loc_71d520
public loc_71d570
public loc_71d57a
public loc_71d587
.text segment byte public use32 'CODE'
_ZN8CGridRef4InitEv:
sub esp, 028h
push esi
push offset gta_empty_string
mov byte ptr [esp + 0Bh], 0
mov dword ptr [esp + 0Ch], 0
call near ptr _ZN8CFileMgr6SetDirEPKc
push offset mode
push offset aDataGridref_da
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov esi, eax
push esi
call near ptr _ZN11CFileLoader8LoadLineEi
add esp, 010h
test eax, eax
je short loc_71d587
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_71d520:
mov cl, byte ptr [eax]
cmp cl, 023h
je short loc_71d57a
test cl, cl
je short loc_71d57a
lea ecx, [esp + 0Ch]
push ecx
lea edx, [esp + 0Ch]
push edx
lea ecx, [esp + 0Fh]
push ecx
push offset aCDS
push eax
call near ptr sscanf
lea edx, [esp + 020h]
push edx
call near ptr sub_836c58
movzx ecx, byte ptr [esp + 01Fh]
mov edx, dword ptr [esp + 020h]
lea ecx, [ecx + ecx*4]
lea ecx, [edx + ecx*2 - 028Bh]
shl ecx, 5
add esp, 018h
add ecx, offset GridRefList
mov edi, edi
loc_71d570:
mov dl, byte ptr [eax]
inc eax
mov byte ptr [ecx], dl
inc ecx
test dl, dl
jne short loc_71d570
loc_71d57a:
push esi
call near ptr _ZN11CFileLoader8LoadLineEi
add esp, 4
test eax, eax
jne short loc_71d520
loc_71d587:
push esi
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
pop esi
add esp, 028h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
