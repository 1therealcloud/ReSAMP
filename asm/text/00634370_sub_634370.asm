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
public sub_634370
public loc_634385
public loc_63439c
public loc_6343a0
public loc_63442a
.text segment byte public use32 'CODE'
sub_634370:
push ebp
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 028h]
test ecx, ecx
lea ebp, [esi + 028h]
push edi
je short loc_634385
push ebp
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_634385:
mov ecx, dword ptr [esp + 014h]
test ecx, ecx
mov dword ptr [ebp], ecx
je short loc_63439c
push ebp
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov byte ptr [esi + 040h], 1
jmp short loc_6343a0
loc_63439c:
mov byte ptr [esi + 040h], 0
loc_6343a0:
mov eax, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [esi + 02Ch], eax
mov eax, dword ptr [esp + 020h]
lea edi, [esi + 030h]
mov ecx, edi
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 024h]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 028h]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr [esi + 03Ch], eax
mov dword ptr [esi + 0Ch], ecx
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
lea edx, [eax + 0F423Fh]
add eax, ecx
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
mov dword ptr [esi + 048h], edx
mov dword ptr [esi + 04Ch], 03F800000h
mov dword ptr [esi + 050h], eax
mov dword ptr [esi + 054h], 0
je short loc_63442a
mov eax, dword ptr [ebp]
push eax
call near ptr sub_617e00
mov edx, dword ptr [edi]
mov eax, dword ptr [edi + 4]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [edi + 8]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esi + 02Ch]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esi + 010h]
push eax
call near ptr sub_617e20
mov ecx, dword ptr [esi + 010h]
push 1
call near ptr dummy_617E50
loc_63442a:
pop edi
pop esi
pop ebp
ret 020h
.text ends
end
