.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleD2Ev:near
extern _ZN6CPools12ms_pTaskPoolE:byte
public _ZN11CTaskSimpleD0Ev
public loc_61a613
.text segment byte public use32 'CODE'
_ZN11CTaskSimpleD0Ev:
push edi
mov eax, ecx
call near ptr _ZN11CTaskSimpleD2Ev
test byte ptr [esp + 8], 1
je short loc_61a613
push esi
mov esi, dword ptr ds:[_ZN6CPools12ms_pTaskPoolE]
mov ecx, dword ptr [esi]
mov edx, eax
sub edx, ecx
mov ecx, dword ptr [esi + 4]
mov edi, esi
sar edx, 7
lea esi, [ecx + edx*1]
or byte ptr [esi], 080h
cmp edx, dword ptr [edi + 0Ch]
pop esi
jge short loc_61a613
mov dword ptr [edi + 0Ch], edx
loc_61a613:
pop edi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
