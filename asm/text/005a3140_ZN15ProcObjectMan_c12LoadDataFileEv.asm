.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CFileLoader8LoadLineEi:near
extern _ZN17ProcSurfaceInfo_c4InitEPcS0_ffiiffffffhh:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern aDataProcobj_da:byte
extern aR:byte
extern aSSFFDDFFFFFFDD:byte
extern sscanf:near
public _ZN15ProcObjectMan_c12LoadDataFileEv
public loc_5a3170
public loc_5a3235
public loc_5a3246
.text segment byte public use32 'CODE'
_ZN15ProcObjectMan_c12LoadDataFileEv:
sub esp, 0B0h
push esi
push edi
push offset aR
push offset aDataProcobj_da
mov esi, ecx
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov edi, eax
push edi
call near ptr _ZN11CFileLoader8LoadLineEi
add esp, 0Ch
test eax, eax
je near ptr loc_5a3246
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5a3170:
mov cl, byte ptr [eax]
cmp cl, 023h
je near ptr loc_5a3235
test cl, cl
je near ptr loc_5a3235
lea ecx, [esp + 030h]
push ecx
lea edx, [esp + 014h]
push edx
lea ecx, [esp + 030h]
push ecx
lea edx, [esp + 024h]
push edx
lea ecx, [esp + 044h]
push ecx
lea edx, [esp + 034h]
push edx
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 028h]
push edx
lea ecx, [esp + 034h]
push ecx
lea edx, [esp + 040h]
push edx
lea ecx, [esp + 04Ch]
push ecx
lea edx, [esp + 058h]
push edx
lea ecx, [esp + 068h]
push ecx
lea edx, [esp + 0ACh]
push edx
push offset aSSFFDDFFFFFFDD
push eax
call near ptr sscanf
mov eax, dword ptr [esp + 070h]
mov ecx, dword ptr [esp + 050h]
mov edx, dword ptr [esp + 068h]
add esp, 040h
push eax
mov eax, dword ptr [esp + 01Ch]
push ecx
mov ecx, dword ptr [esp + 03Ch]
push edx
mov edx, dword ptr [esp + 02Ch]
push eax
mov eax, dword ptr [esp + 018h]
push ecx
mov ecx, dword ptr [esp + 020h]
push edx
mov edx, dword ptr [esp + 02Ch]
push eax
mov eax, dword ptr [esp + 038h]
push ecx
mov ecx, dword ptr [esp + 044h]
push edx
mov edx, dword ptr [esp + 050h]
push eax
push ecx
push edx
lea eax, [esp + 068h]
push eax
mov eax, dword ptr [esi + 4]
lea ecx, [esp + 0ACh]
lea edx, [eax + eax*8]
push ecx
lea ecx, [esi + edx*8 + 8]
call near ptr _ZN17ProcSurfaceInfo_c4InitEPcS0_ffiiffffffhh
inc dword ptr [esi + 4]
loc_5a3235:
push edi
call near ptr _ZN11CFileLoader8LoadLineEi
add esp, 4
test eax, eax
jne near ptr loc_5a3170
loc_5a3246:
push edi
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
pop edi
pop esi
add esp, 0B0h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
