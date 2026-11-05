.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CRenderer25ScanPtrList_RequestModelsER8CPtrList:near
extern sub_407260:near
extern unk_b992c0:byte
public _ZN9CRenderer28ScanSectorList_RequestModelsEii
public loc_555954
public loc_555955
.text segment byte public use32 'CODE'
_ZN9CRenderer28ScanSectorList_RequestModelsEii:
push edi
mov edi, dword ptr [esp + 8]
test edi, edi
jl short loc_555955
push esi
mov esi, dword ptr [esp + 010h]
test esi, esi
jl short loc_555954
cmp edi, 078h
jge short loc_555954
cmp esi, 078h
jge short loc_555954
push ebx
push esi
push edi
call near ptr sub_407260
mov ebx, eax
push ebx
call near ptr _ZN9CRenderer25ScanPtrList_RequestModelsER8CPtrList
add ebx, 4
push ebx
call near ptr _ZN9CRenderer25ScanPtrList_RequestModelsER8CPtrList
and esi, 0Fh
shl esi, 4
and edi, 0Fh
add esi, edi
lea eax, [esi + esi*2]
lea ecx, [eax*4 + unk_b992c0]
push ecx
call near ptr _ZN9CRenderer25ScanPtrList_RequestModelsER8CPtrList
add esp, 014h
pop ebx
loc_555954:
pop esi
loc_555955:
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
