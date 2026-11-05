.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN15CClumpModelInfo14CreateInstanceEP11RwMatrixTag
public loc_4c511c
.text segment byte public use32 'CODE'
_ZN15CClumpModelInfo14CreateInstanceEP11RwMatrixTag:
mov eax, dword ptr [ecx + 01Ch]
test eax, eax
jne short loc_4c511c
xor eax, eax
ret 4
loc_4c511c:
mov eax, dword ptr [ecx]
push esi
push edi
call dword ptr [eax + 02Ch]
mov edi, dword ptr [eax + 4]
mov esi, dword ptr [esp + 0Ch]
add edi, 010h
mov ecx, 010h
rep movsd
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
