.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_
public loc_74c7ad
public loc_74c7c7
.text segment byte public use32 'CODE'
_Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_:
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 014h]
xor esi, esi
mov eax, dword ptr [edi + 024h]
test eax, eax
mov dword ptr [esp + 014h], eax
jle short loc_74c7c7
mov ebx, dword ptr [esp + 01Ch]
mov ebp, dword ptr [esp + 018h]
loc_74c7ad:
mov eax, dword ptr [edi + 020h]
push ebx
mov eax, dword ptr [eax + esi*4]
push eax
call ebp
add esp, 8
test eax, eax
je short loc_74c7c7
mov eax, dword ptr [esp + 014h]
inc esi
cmp esi, eax
jl short loc_74c7ad
loc_74c7c7:
mov eax, edi
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h
.text ends
end
