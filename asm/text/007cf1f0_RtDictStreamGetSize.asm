.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rwSListGetBegin:near
extern __rwSListGetEnd:near
public _RtDictStreamGetSize
public loc_7cf21a
public loc_7cf230
.text segment byte public use32 'CODE'
_RtDictStreamGetSize:
push ebx
mov ebx, dword ptr [esp + 8]
push ebp
push esi
mov eax, dword ptr [ebx + 4]
push edi
push eax
mov edi, 010h
call near ptr __rwSListGetEnd
mov ecx, dword ptr [ebx + 4]
mov ebp, eax
push ecx
call near ptr __rwSListGetBegin
mov esi, eax
add esp, 8
cmp esi, ebp
je short loc_7cf230
loc_7cf21a:
mov eax, dword ptr [esi]
mov edx, dword ptr [ebx]
push eax
call dword ptr [edx + 024h]
add esi, 4
add esp, 4
cmp esi, ebp
lea edi, [edi + eax*1 + 0Ch]
jne short loc_7cf21a
loc_7cf230:
mov eax, edi
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
