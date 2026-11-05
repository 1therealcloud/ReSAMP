.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CEvent_85ACA8__destructor:near
extern _ZN6CPools13ms_pEventPoolE:byte
public _CEvent_85ACA8__scalar_destructor
public loc_4b5a15
public loc_4b5a17
.text segment byte public use32 'CODE'
_CEvent_85ACA8__scalar_destructor:
push esi
push edi
mov edi, ecx
call near ptr _CEvent_85ACA8__destructor
test byte ptr [esp + 0Ch], 1
je short loc_4b5a15
mov esi, dword ptr ds:[_ZN6CPools13ms_pEventPoolE]
mov edx, dword ptr [esi]
mov ecx, edi
sub ecx, edx
mov eax, 078787879h
imul ecx
mov ecx, dword ptr [esi + 4]
sar edx, 5
mov eax, edx
shr eax, 01Fh
add edx, eax
lea eax, [ecx + edx*1]
or byte ptr [eax], 080h
cmp edx, dword ptr [esi + 0Ch]
mov eax, edi
jge short loc_4b5a17
pop edi
mov dword ptr [esi + 0Ch], edx
pop esi
ret 4
loc_4b5a15:
mov eax, edi
loc_4b5a17:
pop edi
pop esi
ret 4
db 090h,090h,090h,090h
.text ends
end
