.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _VectorMultPoint:near
extern _VectorMultPoints:near
extern _VectorMultVector:near
extern _VectorMultVectors:near
extern unk_c97934:byte
public __rwVectorSetMultFn
public loc_7ed5fd
public loc_7ed61a
public loc_7ed637
public loc_7ed660
.text segment byte public use32 'CODE'
__rwVectorSetMultFn:
mov eax, dword ptr [esp + 4]
test eax, eax
jne short loc_7ed5fd
mov eax, offset _VectorMultPoint
loc_7ed5fd:
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c97934]
mov dword ptr [edx + ecx*1 + 8], eax
mov eax, dword ptr [esp + 8]
test eax, eax
jne short loc_7ed61a
mov eax, offset _VectorMultPoints
loc_7ed61a:
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c97934]
mov dword ptr [edx + ecx*1 + 0Ch], eax
mov eax, dword ptr [esp + 0Ch]
test eax, eax
jne short loc_7ed637
mov eax, offset _VectorMultVector
loc_7ed637:
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c97934]
mov dword ptr [edx + ecx*1 + 010h], eax
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr ds:[unk_c97934]
mov ecx, dword ptr ds:[_RwEngineInstance]
test eax, eax
jne short loc_7ed660
mov eax, offset _VectorMultVectors
loc_7ed660:
mov dword ptr [edx + ecx*1 + 014h], eax
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
