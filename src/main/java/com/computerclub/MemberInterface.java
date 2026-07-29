package com.computerclub;

import java.util.List;

public interface MemberInterface {

    List<Member> findAll();

    Member findById(Long id);

    Member save(Member member);

    void deleteById(Long id);
}
