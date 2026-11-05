.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RpAtomicCloneP8RpAtomic:near
extern _Z13RwFrameCreatev:near
extern _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame:near
extern _ZN16CAtomicModelInfo14CreateInstanceEP11RwMatrixTag:near
extern _ZN22CDamageAtomicModelInfo23m_bCreateDamagedVersionE:byte
public _ZN22CDamageAtomicModelInfo14CreateInstanceEP11RwMatrixTag
public loc_4c4923
public loc_4c4953
.text segment byte public use32 'CODE'
_ZN22CDamageAtomicModelInfo14CreateInstanceEP11RwMatrixTag:
mov al, byte ptr ds:[_ZN22CDamageAtomicModelInfo23m_bCreateDamagedVersionE]
test al, al
je short loc_4c4953
mov eax, dword ptr [ecx + 020h]
test eax, eax
jne short loc_4c4923
ret 4
loc_4c4923:
push ebx
push esi
push edi
push eax
call near ptr _Z13RpAtomicCloneP8RpAtomic
mov ebx, eax
call near ptr _Z13RwFrameCreatev
mov esi, dword ptr [esp + 014h]
push eax
lea edi, [eax + 010h]
mov ecx, 010h
push ebx
rep movsd
call near ptr _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame
add esp, 0Ch
pop edi
pop esi
mov eax, ebx
pop ebx
ret 4
loc_4c4953:
jmp near ptr _ZN16CAtomicModelInfo14CreateInstanceEP11RwMatrixTag
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
