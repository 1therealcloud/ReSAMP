.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern dummy_617E50:near
extern sub_617e00:near
extern sub_617e20:near
public sub_634050
public loc_634065
public loc_63407c
public loc_634080
public loc_634114
.text segment byte public use32 'CODE'
sub_634050:
push ebp
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 028h]
test ecx, ecx
lea ebp, [esi + 028h]
push edi
je short loc_634065
push ebp
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_634065:
mov ecx, dword ptr [esp + 018h]
test ecx, ecx
mov dword ptr [ebp], ecx
je short loc_63407c
push ebp
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov byte ptr [esi + 040h], 1
jmp short loc_634080
loc_63407c:
mov byte ptr [esi + 040h], 0
loc_634080:
mov eax, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 024h]
mov dword ptr [esi + 02Ch], eax
mov eax, dword ptr [esp + 028h]
lea edi, [esi + 030h]
mov ecx, edi
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 034h]
mov dword ptr [ecx + 8], edx
mov cl, byte ptr [esp + 030h]
mov edx, dword ptr [esp + 038h]
mov byte ptr [esi + 058h], cl
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [esi + 8], ecx
mov dword ptr [esi + 03Ch], eax
mov dword ptr [esi + 0Ch], edx
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, eax
mov dword ptr [esi + 048h], ecx
mov ecx, dword ptr [esi + 010h]
add eax, edx
test ecx, ecx
mov dword ptr [esi + 04Ch], 03F800000h
mov dword ptr [esi + 050h], eax
mov dword ptr [esi + 054h], 0
je short loc_634114
mov edx, dword ptr [ebp]
push edx
call near ptr sub_617e00
mov ecx, dword ptr [edi]
mov edx, dword ptr [edi + 4]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [edi + 8]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esi + 02Ch]
mov dword ptr [eax + 8], ecx
mov ecx, dword ptr [esi + 010h]
push edx
call near ptr sub_617e20
mov ecx, dword ptr [esi + 010h]
push 1
call near ptr dummy_617E50
loc_634114:
pop edi
pop esi
pop ebp
ret 030h
db 090h,090h,090h,090h,090h,090h
.text ends
end
